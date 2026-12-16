---
name: Franklin–Rajagopalan space with a point at infinity
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FranklinRajagopalanPoint
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, p. 133", note: "spaces built from towers"}
forms:
  subject: the Franklin–Rajagopalan space with a point at infinity
---
## Definition

Let $X$ be the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md),
with the notation of its page: the tower $(T_\alpha)_{\alpha < \tau}$, the sets
$C_\alpha = \mathbb{N} \setminus T_{\alpha + 1}$, the basic sets
$B(\gamma, \alpha, F)$ and the sets $D_\alpha = B(-1, \alpha, \emptyset)$. Add a new
point $\infty$, and let $Z = X \cup \{\infty\}$. For an index $\alpha$ and a finite
$F \subseteq \mathbb{N}$ let
$$N(\alpha, F) = \{\infty\} \cup \big(\mathbb{N} \setminus (C_\alpha \cup F)\big).$$
A set $U \subseteq Z$ is open if $U \cap X$ is open in $X$ and, in case
$\infty \in U$, some $N(\alpha, F)$ is contained in $U$. The space $Z$ is the
**Franklin–Rajagopalan space with a point at infinity**. So the neighbourhoods of
$\infty$ are the sets containing $\infty$ and almost all of some member
$T_{\alpha + 1}$ of the tower, and $\infty$ is attached to the natural numbers only.

This is a topology. Unions of open sets are open. For an intersection of two open
sets $U \supseteq N(\alpha, F)$ and $V \supseteq N(\beta, G)$ with $\alpha \le \beta$,
the set $C_\alpha \setminus C_\beta$ is finite, by property 2 of the sets $C_\alpha$,
and $N(\beta, F \cup G \cup (C_\alpha \setminus C_\beta)) \subseteq U \cap V$. Each
$N(\alpha, F)$ is open, since its points other than $\infty$ are natural numbers,
which are isolated in $X$. So the sets $N(\alpha, F)$ form a neighbourhood base at
$\infty$, and $X$ is [an open subspace of $Z$](results/open-subspace.md).

## Description

The space is [totally separated](totally-separated.md), so Urysohn, since
[totally separated spaces are Urysohn](../../theorems/totally-separated-implies-urysohn.md),
and Hausdorff. It is [separable](separable.md) and
[sequentially compact](sequentially-compact.md), hence countably compact, but not compact (see below). The Franklin–Rajagopalan
space is a subspace that is [open](results/open-subspace.md) and
[dense](results/dense-subspace.md).

It is [not regular](regular.md): the
[point $\infty$ and the closed set of indices cannot be separated](results/infinity-and-indices-not-separated.md),
because [the closure of every neighbourhood of $\infty$ contains a final segment of the indices](results/closure-of-neighbourhood.md).
So, being Hausdorff and countably compact, it is not first countable, by the theorem
that [first countable, countably compact Hausdorff spaces are regular](../../theorems/first-countable-t2-countably-compact-implies-regular.md).
This holds in ZFC, whereas whether the Franklin–Rajagopalan space itself is first
countable depends on the tower number. So first countability cannot be left out of
the theorem that first countable, countably compact Hausdorff spaces are regular, even
for separable spaces.

Being Hausdorff but not regular, it is also not weakly locally
compact, since [weakly locally compact Hausdorff spaces are regular](../../theorems/t2-weakly-locally-compact-implies-regular.md):
indeed [the point $\infty$ has no compact neighbourhood](results/no-compact-neighbourhood.md).
In particular it is not compact, since
[compact spaces are weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md).

Being totally separated, it is totally disconnected, but it is not zero-dimensional,
since [zero-dimensional spaces are completely regular](../../theorems/zero-dimensional-implies-completely-regular.md).
