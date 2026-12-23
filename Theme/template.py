"""template en python format
"""

head = '''
<!DOCTYPE html>
<html lang=\"fr\"><head><title>{title}</title>
<meta http-equiv="Content-type" content=\"text/html charset=utf-8\" />
<link rel=\"stylesheet\" href=\"/assets/style.css\" media=\"all\">
</head>
<body class=\"markdown-body\">
'''

menu = '''
<input type=\"radio\" id=\"men\" name=\"menu\" value=\"site\" class=\"cache\" {statusSite}>
<label for=\"men\">Menu du site</label>

<input type=\"radio\" id=\"tdm\" name=\"menu\" value=\"page\" class=\"cache\" {statusPage}>
<label for=\"tdm\">Menu de la page</label>

<input type=\"radio\" id=\"rien\" name=\"menu\" value=\"fermer\" class=\"cache\">
<label for=\"rien\">(FERMER MENU)</label>\n
'''

footer = '''
<footer></footer>
<div id=\"finish\"><p class="infos">généré depuis 
<a href=\"https://github.com/dev4use/marss\" class=\"trademark\">Marss {version}</a> </p>
{footer}</div>
'''

finHtml = '</body></html>'  # FIX-0004


