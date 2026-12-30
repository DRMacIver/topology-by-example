---
name: 'Continuous self-maps of a connected Tychonoff space with a totally separated puncture that move points to fewer than $\mathfrak c$ values are constant or collapse part of the space to the puncture'
kind: general
concerns:
  properties: [has-dispersion-point, totally-separated, fixed-point-property, completely-regular, t2]
status: lean
lean: TopologyByExample.SequenceApex.Small.classification
---
## Statement

Let $X$ be a [connected](../properties/connected.md),
[completely regular](../properties/completely-regular.md)
[Hausdorff](../properties/t2.md) space with a point $p$ such that
$X\setminus\{p\}$ is [totally separated](../properties/totally-separated.md).
Let $f\colon X\to X$ be a map with
$$
|f[\{x\in X:f(x)\ne x\}]|<\mathfrak c.
$$
Then $f$ is continuous if and only if it is constant or there is a clopen
subset $U$ of $X\setminus\{p\}$ with
$$
f(x)=\begin{cases}x&x\in U,\\p&x\notin U.\end{cases}
$$

## Proof

A map of the displayed form is continuous. In the punctured space the
two defining pieces are clopen, and every neighbourhood of $p$
maps into itself. Its range $U\cup\{p\}$ is connected and closed.

Conversely let $f$ be continuous and nonconstant. Its connected
range must contain $p$, since connected subsets of the totally separated
space $X\setminus\{p\}$ have at most one point. The [retraction criterion](small-moved-image-retraction.md)
then gives $f(p)=p$.

Each closed set $C=U\cup\{p\}$ as above satisfies $f[C]\subseteq C$.
Indeed $f[C]$ is connected and meets $C$ at $p$. The difference
$f[C]\setminus C$ consists of images of moved points and so must
be empty by the [size of a relatively open part](connected-large-difference.md).
Total separation now gives $f(x)\in\{x,p\}$, since any two distinct
points outside $p$ can be separated by a choice of $U$.

The inverse image $f^{-1}(X\setminus\{p\})$ is open. Its complement in the puncture is the set of
moved points and is open as well. This is the required clopen set. $\blacksquare$
