---
name: Countable clopen intersections and Boolean pointwise convergence
kind: general
concerns:
  properties: [zero-dimensional, sequential, frechet-urysohn]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_or_exists_clopen
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md) and
let $2=\{0,1\}$ have the discrete topology. Suppose the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,2)$ is [sequential](../properties/sequential.md). Then either
$C_p(X,2)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md)
or $X$ has a decreasing sequence of clopen sets whose intersection is
not open.

## Proof

Sequentiality gives [countable tightness](sequential-implies-countable-tightness.md).
Consequently $X$ is
[$\omega$-Lindelöf](pointwise-function-space-omega-zero-dimensional.md)
and in particular [Lindelöf](omega-lindelof-finite-powers.md).

Suppose every decreasing sequence of clopen sets has open intersection.
Given $f\in\overline A$ in $C_p(X,2)$, choose a countable
$B\subseteq A$ with $f\in\overline B$. Partition $X$ by declaring
two points equivalent if every function in $B\cup\{f\}$ takes the
same value at both. Each class is open. Indeed, enumerate these
functions, allowing repetitions, and prescribe the values at a
representative for the first $n$ functions. This gives decreasing
clopen sets whose intersection is the class.

By Lindelöfness there are only countably many classes. Choose a set
$D$ of representatives. By continuity of restriction, $f|_D$ lies in
the closure of the restrictions of $B$ in $2^D$. This product is first
countable, hence
[Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md).
Choose a sequence from $B$ converging to $f$ on $D$. Every function
in the sequence and $f$ itself are constant on each class, so the
sequence converges to $f$ on all of $X$. $\blacksquare$
