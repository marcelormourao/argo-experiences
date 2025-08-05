{{- define "simple-rest-api.name" -}}
{{ .Chart.Name }}
{{- end }}

{{- define "simple-rest-api.fullname" -}}
{{ printf "%s-%s" .Release.Name .Chart.Name }}
{{- end }}
