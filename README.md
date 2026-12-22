# Emoine

## 開発環境

golang 1.27.5

node 24.24.0

download https://github.com/protocolbuffers/protobuf/releases

```shell
$ export PATH="$(go env GOPATH)/bin:$PATH"
$ go install google.golang.org/protobuf/cmd/protoc-gen-go@v1.36.12
```

初回のみ必要
```shell
$ make proto
$ cd client
$ npm i
```

起動

```shell
$ make up
$ cd client
$ npm run dev
```

http://localhost:3000/ にアクセス

初回アクセス時はtraQにリダイレクトされるのでOAuth認証を承認し、その後リダイレクトされたページのURLの`https://emoine20.trap.jp`部分を`http://localhost:3000`に変更

終了
```shell
$ make down
```

### 開発環境のadmin権限

[docker-compose.yml の14行目](https://github.com/traPtitech/Emoine/blob/7e1dd81f28802efd9fc68e7931f3f62ce31310cf/docker-compose.yml#L14)にtraQのUUIDを追記することで、開発環境のadminに追加できる
