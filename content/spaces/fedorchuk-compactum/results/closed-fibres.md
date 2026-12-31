---
name: 'At every point a decreasing $\omega_1$-sequence of closed sets controls all closures'
status: lean
lean: TopologyByExample.Independence.fedorchuk_fibres
order: 1
---
## Statement

At every point $p$ of [Fedorchuk’s compactum](../index.md) there is a
decreasing family $(E_\alpha)_{\alpha<\omega_1}$ of closed sets through
$p$ of size at least $2^{\mathfrak c}$ each, refining all neighbourhoods
of $p$. Whenever $p\in\overline A\setminus A$, some $E_\alpha$ lies in
$\overline A$.

## Proof

Let $E_\alpha$ consist of the points agreeing with $p$ in all coordinates
before $\alpha$. These fibres are closed. Basic neighbourhoods test only
finitely many coordinates, so some fibre lies inside each neighbourhood.
The splitting construction leaves a full binary tree of choices of
height $\omega_1$ in every fibre, giving at least
$2^{\aleph_1}=2^{\mathfrak c}$ points.

For $p\in\overline A\setminus A$, countable tightness gives countable
$C\subseteq A$ with $p\in\overline C$. For every $c\in C$, choose one
coordinate where it differs from $p$. Take a diamond guess of the
projection of $C$ at a stage $\alpha$ beyond all the chosen coordinates.
Then the projection of $p$ is an accumulation point of the guessed set.
Indeed, every open cylinder about $p$ using only coordinates before
$\alpha$ meets $C$, and the corresponding projected point differs from
the projection of $p$.

At each later split over this accumulation point the construction puts
points of the guessed set arbitrarily near every point of the new fibre.
This persists at limits because cylinders test finitely many coordinates.
The resulting entire fibre $E_\alpha$ lies in $\overline C$. $\blacksquare$
