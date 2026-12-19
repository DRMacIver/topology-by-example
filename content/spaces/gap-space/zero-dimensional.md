---
value: true
status: lean
lean: instance
---
The isolated singletons are clopen since the space is [$T_1$](t1.md).
For $\alpha<\omega_1$ put
$$
L_\alpha=\{e_\xi:\xi\le\alpha\}\cup D_\alpha.
$$
This is open. At $e_\xi$ with $0<\xi\le\alpha$, take lower
endpoint $0$ and exclude the finite set $D_\xi\setminus D_\alpha$.
Its complement is also open, since at any $e_\xi$ with
$\xi>\alpha$ the lower endpoint $\alpha$ suffices.
The remaining basic neighbourhoods
$N(\beta,\alpha,F)=L_\alpha\setminus(L_\beta\cup F)$ are thus
clopen. $\blacksquare$
