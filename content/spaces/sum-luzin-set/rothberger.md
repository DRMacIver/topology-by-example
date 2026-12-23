---
value: true
status: lean
lean: TopologyByExample.SumLuzinSpace.rothberger
lean_proof: TopologyByExample.SumLuzinSpace.rothberger required_pos_ch
---
*Meagre subsets are countable.* If $\beta\le\alpha$, then neither $x_\alpha$ nor $c_\alpha-x_\alpha$ belongs to $N_\beta$. So
$L\cap N_\beta\subseteq L_\beta$ is countable. Every meagre subset of $\mathbb R$ is covered by countably many of the sets $N_\beta$.

*Selection.* Let $\mathcal U_0,\mathcal U_1,\dots$ be open covers of $L$ and let $\{d_n:n\in\mathbb N\}$ be dense in $L$. Choose
$U_{2n}\in\mathcal U_{2n}$ containing $d_n$. The complement of $\bigcup_nU_{2n}$ in $L$ is nowhere dense, hence countable. List its
points as $e_0,e_1,\dots$, with repetitions if necessary, and choose $U_{2n+1}\in\mathcal U_{2n+1}$ containing $e_n$. If there are no such
points, the odd choices are arbitrary. The chosen sets cover $L$. $\blacksquare$
