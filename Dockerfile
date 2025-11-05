FROM php:8.4-cli

# 安装 GD 依赖
RUN apt-get update && apt-get install -y \
    libpng-dev libjpeg62-turbo-dev libfreetype6-dev zlib1g-dev git unzip \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd

# 安装 composer
# COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer
RUN curl -sS https://getcomposer.org/installer \
    | php -- --install-dir=/usr/local/bin --filename=composer
# 配置阿里云国内加速镜像
# RUN composer config -g repos.packagist composer https://mirrors.aliyun.com/composer/
RUN composer config -g repo.packagist composer https://mirrors.aliyun.com/composer/

WORKDIR /app

ENTRYPOINT ["composer"]
