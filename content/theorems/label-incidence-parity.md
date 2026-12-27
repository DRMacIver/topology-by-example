---
name: Cancellation for ordered label incidences
kind: general
status: lean
lean: TopologyByExample.Gate.Parity.Compatible.no_root
---
## Statement

Fix a positive integer $M$ and work over $\mathbb F_2$. Write
$[j]=\{0,\ldots,j-1\}$. A node $(S,j)$ consists of a terminal label
$j<M$ and a subset $S\subseteq[j]$ of earlier labels.
For $q\in S$ give the incidence $(S,j,q)$ a value $e_j(S,q)$.
The total at $(S,j)$ is
$$
b(S,j)=\sum_{q<j} e_j(S\cup\{q\},q)
       +\sum_{j<k<M} e_k(S\cup\{j\},j).
$$

Suppose $g$ assigns zero or one to each finite set of labels,
with $g(\varnothing)=0$ and $g(\{0\})=1$. Whenever $e_j(S,q)\ne0$,
put $D=S\setminus\{q\}$ and require
$$
g(S\cup\{j\})=g(D\cup\{j\}),\qquad
g(S)=g(D)\ \text{ if some }r\in S\text{ exceeds }q.
$$
Give $(S,j)$ weight $f(S,j)=g(S)+g(S\cup\{j\})$.
It is impossible for the first node $(\varnothing,0)$ to have total one
and every other node of weight one to have total zero.

## Proof

Sum $f(S,j)b(S,j)$ over the nodes. A nonzero incidence $e_j(S,q)$
contributes at both $(S,j)$ and $(D,j)$. The sum of these two
coefficients reduces to $g(S)+g(D)$ by the first equality. If some
$r\in S$ exceeds $q$, this vanishes by the second equality.

Otherwise $q=\max S$. In this case the incidence also contributes
through the second sum at $(D,q)$, with coefficient
$f(D,q)=g(D)+g(S)$. Thus its total coefficient again vanishes.
These account for every term of the sum. The proposed totals would
make the sum equal to $f(\varnothing,0)=1$, a contradiction.
$\blacksquare$
