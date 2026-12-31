---
name: Two permutations in the monodromy group
order: 1
status: lean
lean: TopologyByExample.FiveLetters.action_rich
---
## Statement

The image of $\rho\colon\Gamma\to\operatorname{Sym}(L)$ contains
$e=(0\,2\,4)$ and $h=(0\,1)(2\,3)$.

## Proof

We check that the coverings of the two spines give the same
covering over the common face, then exhibit two loops.

*The core circles.* Over each short open arc of core $i$ choose
an interval of real representatives for its angles. The five
labels give disjoint sheets there. The powers of the core
permutations satisfy
$$
 g_{bi}^{p_i^b}=1,\qquad
 g_{1i}^{q_i}=h g_{0i}^{q_i}
$$
by direct calculation with $p^0=(3,4,3)$, $p^1=(4,5,5)$
and $q=(-1,1,-1)$. The first identity makes
$x\mapsto[p_i^b x,s]$ well defined on the circle. At each
angle of the collar these five attaching values exhaust the
fibre without repetition. Thus each sheet over an arc extends
over the adjacent ends of all incident collar strips. At the
graph the collars attach on each copy separately. This gives a
covering of $K_b$.

*Across the annuli.* Pull the covering back along
$a_b\colon F\to K_b$. On the first graph retain the five labels.
Follow annulus $i$ from a point of label $s$. On the first
third the lift stays in collar $i$ of copy $s$. On the middle
third it runs through
$$
 [p_i^b x+q_i u,s],\qquad 0\le u\le1,
$$
ending at $[p_i^b x,g_{bi}^{q_i}s]$. The last third uses the
collar of copy $g_{bi}^{q_i}s$, so this is the label at the
second graph. By the second identity the two pullbacks match
on the first graph by the identity, on each annulus by its
initial label and on the second graph by $h$ from page zero to
page one. All these identifications are bijections on fibres.
Over the cylinder of each page take the product of its pulled
back covering with the interval. The sheetwise attachments to
the spine and the common face give a covering of $D$.

*The loops.* From $d$ follow the cylinder of page zero to
the initial vertex of its graph. Along collar $i$ at angle zero
go to core $i$, travel one positive turn and retrace the path to
$d$. The two outward segments preserve the labels, while the
core circuit sends $s$ to $g_{0i}s$. Taking $i=2$ and $i=1$
gives $e$ and $h$. Apply the section of $P$ to the reversed
loops to realise these same permutations under $\rho$.
$\blacksquare$
