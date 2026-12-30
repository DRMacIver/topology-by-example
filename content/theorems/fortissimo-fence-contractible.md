---
name: Every fan of fences with Fortissimo endpoints is contractible
kind: general
concerns: {properties: [contractible]}
status: lean
lean: TopologyByExample.FortissimoFence.contractible
---
## Statement

Every [fan of fences](fortissimo-fence.md) is [contractible](../properties/contractible.md).

## Proof

For $a,d\in D$ let $a\wedge d$ take the minimum of the two left
endpoints and the minimum of the two right endpoints. Put $a\wedge\infty=a$.
The truncation $c_a(i,d)=(i,a\wedge d)$ is continuous. It preserves
incidence and initial vertices, is constant on the end of each arm,
and at the distinguished endpoint the cofinite condition at $a$
supplies the required cocountable condition.

For $0\le t<1$ put $q=t/(1-t)$ and $a(t)=[\lfloor q\rfloor,\lceil q\rceil]$.
Use $H(t,x)=c_{a(t)}(x)$ and $H(1,x)=x$. Near each $t<1$ the interval
$a(u)$ contains $a(t)$, so openness under incidence and continuity of
$c_{a(t)}$ give joint continuity there.

For an open set $U$ and integer $N$ put
$$
W_N=\{x\in U:c_a(x)\in U\text{ whenever }R(a)\ge N\}.
$$
These sets cover $U$ since sufficiently late cuts fix each point of a
finite level and eventually send each endpoint in $U$ into $U$.

Each $W_N$ is open. Incidence and the condition on initial vertices
hold for every truncation. At a finite level there are only finitely
many possible truncated levels, so only finitely many exceptional
labels at $p$. If an endpoint belongs to $W_N$, its whole tail with
$R(d)\ge N$ belongs to $W_N$ because $R(a\wedge d)=\min(R(a),R(d))$.
At the distinguished endpoint take the countable union of the exceptional
sets for all the cuts and for the endpoint itself.

Now $R(a(t))$ tends to infinity as $t$ tends to $1$. Any $W_N$ containing
$x$ supplies the required neighbourhood at $(1,x)$. This gives a homotopy
from a map into the initial vertices to the identity. The initial vertices
belong to exactly the same open sets, so the first map is homotopic to
a constant map by switching between the two maps at any fixed time. $\blacksquare$
