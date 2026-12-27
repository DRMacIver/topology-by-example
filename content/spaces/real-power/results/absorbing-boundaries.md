---
name: 'Complements of absorbing boundaries'
order: 30
status: lean
lean: TopologyByExample.Banach.homeomorph_realPower_of_boundary
---
## Statement

Suppose $X$ is homeomorphic to the [Hilbert cube](../../hilbert-cube/index.md)
$Q=I^{\mathbb N}$. Call $B\subseteq X$ an *absorbing boundary* if it
is a countable union of compact sets and has the following two properties.

* Continuous maps $X\to X\setminus B$ approximate the identity uniformly.
* For each compact $C\subseteq B$, embeddings $X\to B$ fixing $C$
  pointwise approximate the identity uniformly.

Uniform approximation can be taken in any compatible metric, by
compactness. If $X\setminus A$ is an absorbing boundary, then $A$ is
homeomorphic to $\mathbb R^{\mathbb N}$.

## Proof

Identify $X$ with $Q$. We first describe an absorbing boundary whose
complement is a product of open intervals. We then carry any absorbing
boundary onto it by a homeomorphism of $Q$.

*The union of the faces.* Let $D$ consist of points with at least one
coordinate equal to $0$ or $1$. The faces are compact, and shrinking
all coordinates towards $1/2$ by the same small proportion approximates
the identity by maps missing $D$.

Fix compact $C\subseteq D$. Preserve an arbitrarily long initial block of
coordinates. In the remaining coordinates put
$$
  f(x)_n=(1-t_n(x))x_n+t_n(x)c_n(x),
$$
where the list $c_n$ repeats the constant zero and each coordinate
projection infinitely often. For nonempty $C$ let $t_n(x)$ be the
smaller of $1$ and $n$ times the distance in the maximum norm from
the first $n$ entries of $x$ to the first-$n$ projection of $C$.
For empty $C$ take $t_n=1$. This map is continuous and fixes $C$.
If $f(x)\in C$, induction gives $f(x)_n=x_n$ for every $n$, since
agreement on the preceding entries forces $t_n(x)=0$.
If $C$ is nonempty and $x\notin C$,
some finite prefix has positive distance from the corresponding
projection of $C$, by closedness. Thus for every $x\notin C$,
eventually $t_n(x)=1$.
The tail then contains a zero and records the entire input. This proves
injectivity and membership in $D$, so compactness gives the required
embedding.

*Matching two boundaries.* Write $B=X\setminus A$. Every compact
subset of $B$ or of $D$ is a
[Z-set](../../../theorems/hilbert-cube-z-set-approximation.md), since
the identity can be approximated by maps missing the whole boundary.
The same property holds for its image under any homeomorphism, by
conjugating the approximations.

Start with the identity and the empty matched sets. Suppose a
homeomorphism $h$ carries a compact $S\subseteq B$ onto $T\subseteq D$.
To enlarge $S$ by a compact $L\subseteq B$, choose an embedding $j$
of $Q$ into $D$ fixing $T$ and arbitrarily close to the identity.
On $S\cup L$ the embeddings $h$ and $j\circ h$ have Z-set images.
By [controlled Z-set unknotting](../../../theorems/hilbert-cube-controlled-unknotting.md)
a homeomorphism as close to the identity as desired carries the first
embedding to the second. Postcompose $h$ with it. This preserves $h$
on $S$ and matches $S\cup L$ to a compact subset of $D$.
Applying the same step to the inverse enlarges the matched set in $D$.

Alternate these steps through countable compact covers of both
boundaries. At step $n$ make the changes in the map and its inverse
uniformly smaller than $2^{-n}$, possible by uniform continuity on $Q$.
Both sequences converge uniformly to continuous maps. The limits
are inverse by passing to the limit in the two composition identities.
Every matched pair is preserved thereafter, so the limiting homeomorphism
takes $B$ onto $D$. It takes $A$ onto $(0,1)^{\mathbb N}$, homeomorphic
to $\mathbb R^{\mathbb N}$ by applying $t\mapsto\log(t/(1-t))$ in each
coordinate. $\blacksquare$
