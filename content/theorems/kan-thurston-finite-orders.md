---
name: A finite Kan–Thurston theorem for order complexes
kind: general
concerns: {properties: [aspherical, cw-complex, compact, acyclic], spaces: [higman-four-block-complex]}
status: lean
lean: TopologyByExample.KanThurston.exists_aspherical_replacement
---
## Statement

For every finite partially ordered set $P$ there are a finite partially
ordered set $T$ and a monotone surjection $q:T\to P$ such that the
order complex $|T|$ is [aspherical](../properties/aspherical.md) and
$$
|q|_*:H_n(|T|;R)\longrightarrow H_n(|P|;R)
$$
is an isomorphism for every commutative ring $R$ and every $n\ge 0$.
The order complex is the geometric realization of the simplicial
complex of nonempty chains.

## Proof

It suffices to construct $q$ so that $T$ is aspherical in its upper-set
topology and the inverse image of each principal lower set is
[acyclic](../properties/acyclic.md). McCord’s comparison gives
asphericity of $|T|$, and the
[lower ideal criterion](order-realization-acyclic-fibres.md) gives
all the homology isomorphisms.

*The induction.* Process the elements of $P$ in an order in which
each appears after all its strict predecessors. At each stage we
have a finite order $X$ and a monotone map $q:X\to P$ whose image
is precisely the set of elements already processed. For every lower
set $A\subseteq P$ write $X_A=q^{-1}(A)$. Maintain the following
additional data.

* A finite order $W$ has subsets $W_A$, increasing with $A$.
  Each $W_A$ admits a monotone retraction from $W$.
* A monotone $u:X\to W$ restricts to an
  [acyclic envelope](kan-thurston-attachment.md)
  $u_A:X_A\to W_A$ for every lower set $A$.
* For each element $y$ already processed, $X_{P_{\le y}}$ is acyclic.

Initially take $X$ empty and $W$ and all $W_A$ a single point.
The action condition on the empty order is vacuous.

*Adjoining an element.* Fix the
[lifted loop](kan-thurston-loop.md) $h:J\to H$ with $h(l)=h(r)=b$.
Every flat labelling on $J$ has a unique normalized transport from
a specified vertex, since $J$ is contractible. Let $p$ be the next
element and $F=\{y:y<p\}$. Write $R=X_F$, $Y=W_F$, $f:R\hookrightarrow X$,
$g=u_F:R\to Y$ and $v:Y\hookrightarrow W$. Then $uf=vg$.
The map $v$ admits extensions of actions by pulling labels back along
the retraction onto $Y$.

Use the [double mapping cylinder](double-cylinder-homology.md) $D$
and the sections $s_j(x)=(x,j)$. Form
$$
B=D(f,s_l),\qquad
X'=D(R\xrightarrow{s_r}R\times J\hookrightarrow B,g),\qquad
W'=D(uf,s_b).
$$
The comparison $u':X'\to W'$ follows $h$ on the product, uses $u$
and $v$ on the two ends, and sends the two middle copies of $R$ to
the single middle copy. Keep $q$ on $X$ and send all new points
of $X'$ to $p$. This is monotone because the first attachment uses
only strict predecessors of $p$. It hits $p$ since $Y$ is acyclic
and therefore nonempty.

*Restrictions and retractions.* In $W'$ retain $W_A$ and include all
the new points precisely when $p\in A$. When $p\notin A$, the two
restricted orders and their map are unchanged. Retract $W'$ to $W$
by forgetting $H$ and applying $uf$ to the first coordinate, then
use the old retraction.

When $p\in A$, we have $F\subseteq A$. The restricted orders are
given by exactly the same formulas with $X_A,W_A$ replacing $X,W$,
and with $R,Y$ unchanged. The inclusion $Y\to W_A$ still has a left
inverse given by restricting the old retraction onto $Y$. The
[attachment theorem](kan-thurston-attachment.md) makes the restricted
comparison an acyclic envelope. To retract $W'$ onto the enlarged
$W_A$, extend the old retraction by the identity on the new points.
This is monotone because the old retraction fixes $uf(R)\subseteq W_A$.

*Principal lower sets.* Those ending at previously processed elements
are unchanged. For $A=P_{\le p}$ the old $X_A$ equals $R$. Thus
the first attaching map for this restriction is the identity.
Projection of the restricted $B$ to $X_A$ induces a homology
isomorphism, by the double cylinder calculation and contractibility
of $J$. The other section at $r$ therefore also induces an isomorphism.
The double cylinder calculation applied once more shows that
$Y\to X'_A$ is a homology equivalence, so $X'_A$ is acyclic.

All orders remain finite. At the last stage take $T=X$.
The envelope over $P$ gives asphericity of $T$, and the principal
lower sets give the desired homology comparison. $\blacksquare$
