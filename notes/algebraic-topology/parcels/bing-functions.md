# A locally contractible modification of Bing's cube

Target TBE-OP-11402. This is the argument to check before registering the
space. Use all finite-range real functions on the set of subsets of the
reals. At the principal evaluations $e_r(A)=1_{r\in A}$ take the topology
of pointwise convergence. At other points take uniform convergence. Write
$D=\{e_r:r\in\mathbb R\}$ and $M=X\setminus D$.

* The coordinates separate points, and $D$ is closed discrete. The
  coordinate $\{r\}$ distinguishes $e_r$ from the other evaluations.
  A nonprincipal point has a uniform ball missing $D$, by the uniform
  separation of the evaluations. Any choice of neighbourhoods of the
  evaluations covers some binary vector infinitely often, by the cylinder
  lemma for Bing's Example G. Thus even collectionwise Hausdorffness fails.
* Take a finite open tube at $e_r$ excluding all other evaluations, or a
  uniform open ball missing $D$. These form a basis of convex sets. Straight
  contraction to the centre is continuous. At a nonprincipal input, use
  uniform convergence. At the only possible principal input, the centre,
  the contraction is stationary and finite coordinate tests suffice.
* For any subset $B\subseteq D$ inside an open set $U$, choose at each
  $e_r\in B$ a finite tube of radius $\epsilon_r$ inside $U$. Take the
  union of the tubes of half radius, and intersect with the open half-space
  where the coordinate $\{r:e_r\in B\}$ exceeds $1/2$. Its closure on $D$
  lies in $B$. At $y\in M$ there is a positive uniform lower bound for the
  nonzero distances between the values of $y$ and the two possible values
  of an evaluation. Thus if $y$ is sufficiently near even one of the half
  tubes, it belongs to the corresponding original tube. Indeed at any
  failing coordinate the original distance is at least $\epsilon_r$, and
  moving by less than half the lower bound cannot make that distance
  strictly less than $\epsilon_r/2$.
* For an open cover apply this to each member with its trace on $D$.
  The closed remainder lies in $M$. Use the same argument to shrink
  around $D$ in the complement of the remainder, giving a neighbourhood
  of the remainder with closure in $M$. Shrink the cover on the metrizable
  $M$ and cut the shrunken sets down to this neighbourhood. Combining the
  two shrinkings proves the required result.
* Each continuous map $f$ from a compact space meets just finitely many
  $e_r$, say with labels $r\in S$. The function
  $g(x)(A)=f(x)(A\cap S)$ is continuous for the uniform
  topology and agrees with $f$ wherever $f$ is principal. The straight
  homotopy from $f$ to $g$ is therefore continuous, and $g$ contracts to
  zero in the uniform topology. In particular all sphere maps contract.
* Yet every self-map homotopic to the identity fixes a principal point.
  At any fixed time the nonprincipal images of the evaluations form a
  separable metric subspace. Any family of disjoint open sets meeting
  them pulls back to disjoint open sets meeting $D$, hence is countable
  by the same cylinder argument. Countably many dense times therefore
  give a separable union of nonprincipal images. At each moved evaluation,
  follow the path up to its first departure from that point. It passes
  through nonprincipal values arbitrarily near departure, since locally
  no other evaluation occurs. Thus the moved evaluations are all in the
  closure of one countable set. This is impossible for all of $D$,
  since on a countable set only continuum many coordinate columns can
  differ, but on $D$ all $2^{\mathfrak c}$ columns differ.
* Take two copies of the reals as labels. Let $\tau$ swap the copies,
  and let $B$ be the first copy. For a finite-range function $x$ put
  $w(x)=1-|x(B)-x(B^c)|$. Permute the coordinates by $\tau$ and add
  $w(x)$ to every value. This swaps the two distinguished coordinates
  up to a common shift, so it preserves $w$. Its inverse permutes again
  and subtracts $w$. At each evaluation $w$ vanishes, so both maps
  permute the evaluations. At such points continuity follows coordinate
  by coordinate, and elsewhere in the uniform norm. A fixed point would
  take equal values on $B$ and its complement, making the shift one.
  This is impossible, for example on the empty coordinate.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
