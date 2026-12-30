---
name: Attaching a cylinder to a Hilbert cube factor
kind: general
concerns:
  spaces: [hilbert-cube]
  properties: [compact, metrizable]
status: lean
lean: TopologyByExample.ConeSquare.Arm.factor
references:
  - {source: west-1974-sums, locator: "Theorems C and D and Lemma 6", note: "The intermediate sum and mapping cylinder theorems, quoted there from earlier papers, each of which contains this result, and the tilting argument."}
---
## Statement

Write $I=[0,1]$ and let $Q=I^{\mathbb N}$ be the
[Hilbert cube](../spaces/hilbert-cube/index.md). A *Hilbert cube factor*
is a space $B$ with $B\times Q$ homeomorphic to $Q$.

Let $B$ be compact metrizable and $A$ closed in $B$. If $A$ and $B$ are
Hilbert cube factors, so is the mapping cylinder of the inclusion,
$$
X=(B\times\{0\})\cup(A\times I)\subseteq B\times I.
$$

## Proof

Add a second cylinder in a new coordinate $t$, forming
$$
Y=\{(b,l,t)\in B\times I^2:(b,l)\in X,\ lt=0\}.
$$
We show that $Y\times Q$ is a copy of $Q$ and that the projection
$p\colon Y\times Q\to X\times Q$ forgetting $t$ satisfies
[Bing's shrinking criterion](shrinking-compact-quotients.md).

*The two cylinders.* In any copy of $Q$, a
[Z-set](hilbert-cube-z-set-approximation.md) homeomorphic to $Q$ can
serve as the entire bottom face in a parametrisation by $I\times Q$.
Indeed, $I\times Q$ is homeomorphic to $Q$ by reindexing. Its bottom face
is a Z-set since the interval coordinate can be pushed away from zero.
[Z-set unknotting](hilbert-cube-z-set-unknotting.md) therefore extends any
chosen identification of this face with the given Z-set.

The two pieces of $Y\times Q$ are copies of $A\times I\times Q$ and
$B\times I\times Q$, hence copies of $Q$. Their intersection $A\times Q$
is a Z-set in each, since it lies in the corresponding bottom face.
Parametrise both pieces as cylinders on this intersection. Gluing along
their bottom faces gives $[-1,1]\times A\times Q$, homeomorphic to $Q$.

*Tilting the top face.* Fix a compatible metric on $X$. We construct
a homeomorphism $e$ of $Y\times Q$ moving the $X$ coordinate arbitrarily
little, so that the image of the set $t=1$ is a union of $p$-fibres.

Split a coordinate $k\in I$ off $Q$, writing the domain as
$Y\times I\times Q$. In it consider
$$
T=\{t=1\},\qquad F=\{l=0,\ k=1\},\qquad D=T\cap F.
$$
The set $F$ is a union of $p$-fibres. We map $T$ onto $D$ and,
separately, $F$ onto $D$.

On $I_t\times I_k\times Q$ there is a homeomorphism carrying the face
$t=1$ onto the corner $t=k=1$ and fixing the face $t=0$ pointwise.
Identify the first face with the corner by reindexing $I_k\times Q$
as $Q$. Together with the identity on the opposite face this is a
homeomorphism between Z-sets, since the two end faces can be avoided
simultaneously by pushing the interval into its interior. Extend it by
unknotting. Apply it independently of $b$ on $l=0$ and extend by the
identity over $t=0$. This carries $T$ onto $D$ without changing $X$.

Now $F$ is a Z-set since it lies in $k=1$. It is homeomorphic to
$B\times I_t\times Q$, hence to $Q$. Use the bottom-face parametrisation
above to write the whole space as $B\times I_s\times I_t\times Q$, with
$s=0$ giving $F$ by its displayed coordinates. On $0\le s\le a$ use
the same face-to-corner construction, sending $s=0$ onto $s=0,\ t=1$,
fixing $s=a$ and keeping $b$ unchanged. Extend by the identity on
$s\ge a$. This maps $F$ onto $D$. By compactness, for sufficiently small
$a>0$ the $X$ coordinate of every point in $0\le s\le a$ is uniformly
close to $(b,0)$. The homeomorphism and its inverse therefore move $X$
arbitrarily little. Composing the first map with the inverse of this one
gives $e$.

*Controlling the whole product.* Equip each product with the maximum of
compatible metrics on its factors. To move $X\times Q$ arbitrarily little,
keep a sufficiently long finite prefix of $Q$ fixed and perform the entire
construction on the remaining cube. Agreement on that prefix forces the
distance in $Q$ to be arbitrarily small by compactness. The image of
$t=1$ is still a union of $p$-fibres.

*Changing the height scale.* Put $f=p\circ e$. If $f(z)=f(w)$ and
$t(z)=1$, then $t(w)=1$. For any $\eta>0$ we construct an increasing
homeomorphism $g$ of $I$ such that
$$
f(z)=f(w)\ \Longrightarrow\ |g(t(z))-g(t(w))|<\eta.
$$
Start with $u(t)=t$. At each step $u$ is strictly increasing and continuous
with $u(0)=0$, $u(1)=m$ a positive integer, and its oscillation on each
fibre of $f$ is less than $2$. The compact set of pairs with $f(z)=f(w)$
and $u(t(w))\le m-1$ misses $t(z)=1$. Choose $a<1$ so every such pair
has $t(z)\le a$. Add to $u$ a function zero up to $a$ and linear from
there to $1$ at $1$. If $t(z)>a$ and $f(z)=f(w)$, the new value at $z$
is at most $m+1$ and that at $w$ exceeds $m-1$. For $t(z)\le a$ the
difference in this order cannot increase. This proves the oscillation
bound at the next step. Once $m>2/\eta$, take $g=u/m$.

*Shrinking.* Denote the homeomorphism replacing $t$ by $g(t)$ by $G$.
It is well defined since $g(0)=0$. Set $h=G\circ e^{-1}$. Then
$p\circ h=p\circ e^{-1}$ is uniformly close to $p$. On each $p$-fibre
the $X\times Q$ coordinates of the images under $h$ are consequently
close to one another. Their heights differ by less than $\eta$ since
$e^{-1}$ takes this fibre to an $f$-fibre. Both bounds can be made
arbitrarily small. Bing's criterion now gives a homeomorphism
$Y\times Q\cong X\times Q$. $\blacksquare$
