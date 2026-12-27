---
property: hereditarily-lindelof
value: true
status: lean
lean: instance
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, Lemma 6.1, p. 868'
    note: 'The same comparison proves Lindelöfness there.'
---
Every neighbourhood of $x$ [contains a right interval](../results/neighbourhoods.md)
$[x,b)$ for some $b>x$. Thus the identity from the
[Sorgenfrey line](../../../spaces/sorgenfrey-line/index.md)
to $X_{\mathcal I}$ is continuous. For any subset its restriction
is a continuous surjection from a Lindelöf space, by the
[hereditary Lindelöf property of the Sorgenfrey line](../../../spaces/sorgenfrey-line/hereditarily-lindelof.md).
Consequently the subset is Lindelöf. $\blacksquare$
