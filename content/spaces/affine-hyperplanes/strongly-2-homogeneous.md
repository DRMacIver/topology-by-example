---
value: true
status: lean
lean: TopologyByExample.AffineHyperplanes.two
---
Given $a\ne b$ and $c\ne d$, choose a coordinate projection separating
$a,b$ and another separating $c,d$. If neither projection separates both
pairs, their sum does. Write $f$ for the resulting function and set
$$
t(x)=\frac{f(x)-f(a)}{f(b)-f(a)},\qquad
h(x)=x+c-a+t(x)\bigl((d-c)-(b-a)\bigr).
$$
Then $h(a)=c$, $h(b)=d$ and
$$
\frac{f(h(x))-f(c)}{f(d)-f(c)}=t(x).
$$
Hence the same construction with the pairs exchanged gives the
inverse of $h$. Composing any affine function of finitely many
coordinates with either map gives another such function, proving
continuity in both directions. $\blacksquare$
