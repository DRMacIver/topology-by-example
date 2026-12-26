---
name: Two half-line remainders with a shared open point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoHalfLineRemainders.Space
  module: TopologyByExample.Spaces.TwoHalfLineRemainders
forms:
  subject: the two half-line remainders with a shared open point
---
## Definition

Let $H^*$ be the [Stone–Čech remainder of the half-line](../beta-half-line-remainder/index.md).
Choose a [cozero set](../../glossary/zero-and-cozero-sets.md) $U$ in $H^*$
and a point $p\in\overline U\setminus U$. Such a choice is possible.
The nontrivial compact Hausdorff space $H^*$ admits a continuous real
function taking the values $0$ and $1$ at two distinct points. Its
cozero set is open, nonempty and proper, so it cannot be closed because
$H^*$ is [connected](../beta-half-line-remainder/connected.md).

Take the disjoint sum $D=H^*_0\sqcup H^*_1$ of two copies of $H^*$.
Write $p_i$ and $U_i$ for the copies of $p$ and $U$. Adjoin a point
$r$ and put $X=D\cup\{r\}$. A subset $V$ of $X$ is open if $V\cap D$
is open in $D$ and
$$
p_0\in V\text{ or }p_1\in V\quad\Longrightarrow\quad r\in V.
$$
This is the [ultrafilter attachment](../../operators/ultrafilter-attachment.md)
to $D$ with marks $p_0,p_1$ and singleton core $\{r\}$.

## Description

The space is a [compact](compact.md), [connected](connected.md)
[$T_0$](t0.md) [F-space](f-space.md). The cozero sets $U_0,U_1$
have disjoint closures, but any zero sets containing them must both
contain $r$. Thus $X$ fails the
[zero-set form of the F-space property](zero-set-f-space.md).

The space is [Baire](baire.md) and has
[no nontrivial convergent sequence](has-nontrivial-convergent-sequence.md).
It is [countable-dimensional](countable-dimensional.md) and has
[covering dimension at most one](dim-at-most-one.md).
