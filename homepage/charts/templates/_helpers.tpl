{{- define "homepage.namespace" -}}
{{- default .Release.Namespace .Values.namespace -}}
{{- end -}}

{{- define "homepage.rbacName" -}}
{{- printf "%s-%s" (include "homepage.namespace" .) .Release.Name -}}
{{- end -}}

{{- define "homepage.selectorLabels" -}}
app.kubernetes.io/name: homepage
app.kubernetes.io/instance: {{ .Release.Name | quote }}
{{- end -}}
