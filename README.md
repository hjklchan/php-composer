# Build Docker Image
```
docker build [-f docker/composer/Dockerfile] -t composer .
```

# Run Composer Command
docker run --rm -it -v $PWD:/app composer install