---
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_countablyTightSpace_of_towerNumber_eq
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.TailCleanup2MainClosures.franklinRajagopalan_not_countablyTightSpace_of_towerNumber_ne
---
The space is countably tight if and only if $\mathfrak{t} = \aleph_1$.

## If $\mathfrak{t} = \aleph_1$

Then the space is [first countable](first-countable.md), and every first countable space is Fréchet–Urysohn, sequential, and countably tight. $\blacksquare$

## If $\mathfrak{t} \ne \aleph_1$

Then $\tau > \omega_1$, so $\omega_1$ is an index point of the space. The point $\omega_1$ lies in the closure of the set of countable ordinal indices $\{\alpha : \alpha < \omega_1\}$, yet every countable subset of those indices is bounded above by some $\beta < \omega_1$, so the basic neighbourhood $B(\beta, \omega_1, \emptyset)$ separates $\omega_1$ from its closure. Thus the space is not countably tight, and hence neither sequential nor Fréchet–Urysohn. $\blacksquare$
