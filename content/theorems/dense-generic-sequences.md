---
name: 'Generic sequences with dense tails under CH'
kind: general
concerns:
  properties: [baire, second-countable, separable]
  operators: [product]
axioms: [ch]
status: lean
lean: TopologyByExample.BooleanLuzin.exists_dense_generic
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). In every nonempty
second-countable [Baire space](../properties/baire.md) $A$ there is a
sequence $(x_\alpha)_{\alpha<\omega_1}$ such that every tail is dense
and the sequence is generic in finite powers.

Here *generic in finite powers* means that for each $m\geq 1$ and
each residual $R\subseteq A^m$, some $\beta<\omega_1$ satisfies
$$
(x_{\alpha_1},\ldots,x_{\alpha_m})\in R
\quad\text{whenever}\quad
\beta\leq\alpha_1<\cdots<\alpha_m<\omega_1.
$$
A set is *residual* if it contains a countable intersection of dense
open sets.

## Proof

For a residual $R\subseteq A^{m+1}$, the section
$R_x=\{y:(x,y)\in R\}$ is residual for a residual set of $x\in A$.
Indeed, for a dense open $G\subseteq A^{m+1}$ and a nonempty basic
open $V\subseteq A^m$, the projection of
$G\cap(A\times V)$ onto $A$ is open dense. Intersect these projections
over a countable base of nonempty $V$ and a countable family of such
$G$ with intersection contained in $R$. For $m=0$ the condition
is just $x\in R$.

Each finite power has a countable base, so there are at most
$\mathfrak c$ closed nowhere dense subsets in each power. List all
their complements as requirements indexed by $\omega_1$, using CH.
Also schedule a nonempty basic open set $W_\alpha\subseteq A$ at
each stage, with each nonempty basic open set occurring cofinally
often. For this, assign disjoint sets of $\aleph_1$ stages to the
countably many basic sets, using
$\aleph_0\cdot\aleph_1=\aleph_1$.

At stage $\alpha$, only countably many requirements appeared at earlier
stages. Choose $x_\alpha\in W_\alpha$ so that every earlier requirement
of one variable holds at $x_\alpha$ and the section at $x_\alpha$ of
every earlier requirement of higher arity is residual. The section
argument and the Baire property permit this choice. Record all these
sections as further requirements, together with the scheduled ones.

For a requirement recorded at stage $\xi$, successive substitution
of points with strictly increasing indices greater than $\xi$ gives
the required membership. For a residual set, take a countable family
of listed requirements whose intersection it contains and pass beyond
all their stages. This is still a countable ordinal. The visits to the
$W_\alpha$ ensure that every tail is dense. $\blacksquare$
