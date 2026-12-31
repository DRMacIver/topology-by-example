---
name: 'Moving images to positive height in any open subset'
kind: general
concerns:
  properties: [metrizable, contractible]
status: lean
lean: TopologyByExample.LuzinResolution.move
---
## Statement

Let $U$ be open in the [resolved prism](resolved-prism.md) $X_E$.
Any continuous map $f:M\to U$ whose image meets only countably
many exceptional fibres is homotopic in $U$ to a map into
$U^+=U\cap\{v>0\}$.

## Proof

Let $K=f[M]$. By the [countable coordinate embedding](resolved-prism-countable-coordinates.md)
the space $K$ is metrizable. Use the [push](resolved-prism-push.md)
for the sites met by $K$. Its restriction $(s,p)\mapsto P_s(p)$
to $[0,1]\times K$ is continuous. Thus
$$
V=\{(s,p)\in[0,1]\times K:P_s(p)\in U\}
$$
is open and contains $\{0\}\times K$.

Give the cylinder the maximum product metric. If $V$ is the whole
cylinder take $\delta(p)=1$. Otherwise put
$$
\delta(p)=\min\{1,\tfrac12 d((0,p),V^{\mathrm c})\}.
$$
This function is continuous and positive. The segment
$[0,\delta(p)]\times\{p\}$ stays in $V$. Hence
$(s,m)\mapsto P_{s\,\delta(f(m))}(f(m))$ is the required homotopy.
$\blacksquare$
