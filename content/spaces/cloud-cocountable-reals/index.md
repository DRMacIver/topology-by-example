---
name: "Semiregular cloud extension of the cocountable reals"
construction: base
lean:
  type: TopologyByExample.Clouds.C
  module: TopologyByExample.Spaces.Clouds
forms:
  subject: the semiregular cloud extension of the cocountable real line
---
## Definition

Start with the cocountable topology on $\mathbb{R}$, and attach to every point $x \in \mathbb{R}$ a cloud of continuum many new isolated points $\{(x, r) : r \in \mathbb{R}\}$. A subset $U$ is open if its trace on the base $\mathbb{R}$ is cocountably open and, for every base point $x \in U$, all but countably many points $(x, r)$ of its cloud belong to $U$.

## Description

The space is [T₁](t1.md), [semiregular](semiregular.md), [anticompact](anticompact.md), and has [KC square](kc-square.md), yet is [not sober](sober.md).
