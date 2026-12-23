---
name: 'Other properties: countability, compactness, separation, and connectedness'
properties:
- t0
- t1
- t2
- urysohn
- regular
- completely-regular
- normal
- completely-normal
- perfectly-normal
- connected
- path-connected
- locally-connected
- locally-path-connected
- totally-disconnected
- totally-separated
- zero-dimensional
- first-countable
- second-countable
- separable
- lindelof
- metrizable
- compact
- sigma-compact
- countably-compact
- sequentially-compact
- weakly-locally-compact
order: 8
chains:
  - [ma-aleph-one-sigma-compact-perfectly-normal-implies-hereditarily-separable, hereditarily-separable-implies-separable]
  - - ma-aleph-one-locally-compact-t2-ccc-countably-tight-implies-separable
    - regular-weakly-locally-compact-implies-locally-compact
    - countable-fan-tightness-implies-countable-tightness
    - countable-strong-fan-tightness-implies-countable-fan-tightness
    - first-countable-implies-countable-strong-fan-tightness
    - countable-spread-implies-countable-chain-condition
    - countable-extent-t1-gdelta-space-implies-countable-spread
    - perfectly-normal-implies-gdelta-space
    - limit-point-compact-implies-countable-extent
    - countably-compact-implies-limit-point-compact
sparse:
  witnesses: certificates/other-properties/witnesses.json
  allow_unresolved: true
  conditional_recipes:
  - recipe: compact-suslin-interval
    axioms:
    - binary-souslin-tree
  - recipe: franklin-rajagopalan-power
    axioms:
    - tower-number-aleph-one
  - recipe: indiscrete-loop-blowup(compact-suslin-interval)
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: indiscrete-loop-blowup(product(suslin-cantor-cone, discrete-naturals))
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(sum(erdos-norm-extension, nyikos-diamond-dowker))
    axioms:
    - diamond
  - recipe: indiscrete-loop-blowup(suslin-cantor-cone)
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(suslin-line)
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(todorcevic-strong-s-space)
    axioms:
    - bounding-number-aleph-one
  - recipe: indiscrete-loop-blowup(uniform-cone(compact-suslin-interval))
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(uniform-cone(franklin-rajagopalan-power))
    axioms:
    - tower-number-aleph-one
  - recipe: indiscrete-loop-blowup(uniform-cone(suslin-cantor-cone))
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(uniform-cone(suslin-line))
    axioms:
    - binary-souslin-tree
  - recipe: indiscrete-loop-blowup(uniform-cone(todorcevic-strong-s-space))
    axioms:
    - bounding-number-aleph-one
  - recipe: indiscrete-loop-blowup(wedge(suslin-line, arcless-hereditarily-decomposable-continuum))
    axioms:
    - binary-souslin-tree
  - recipe: nyikos-diamond-dowker
    axioms:
    - diamond
  - recipe: product(compact-suslin-interval, discrete-naturals)
    axioms:
    - binary-souslin-tree
  - recipe: product(nyikos-diamond-dowker, indiscrete-pair)
    axioms:
    - diamond
  - recipe: product(sum(nyikos-diamond-dowker, rationals), indiscrete-pair)
    axioms:
    - diamond
  - recipe: product(suslin-cantor-cone, discrete-naturals)
    axioms:
    - binary-souslin-tree
  - recipe: product(todorcevic-strong-s-space, indiscrete-pair)
    axioms:
    - bounding-number-aleph-one
  - recipe: product(uniform-cone(suslin-line), discrete-naturals)
    axioms:
    - binary-souslin-tree
  - recipe: product(uniform-cone(todorcevic-strong-s-space), discrete-naturals)
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(compact-suslin-interval, compact-suslin-interval)
    axioms:
    - binary-souslin-tree
  - recipe: sum(compact-suslin-interval, indiscrete-pair)
    axioms:
    - binary-souslin-tree
  - recipe: sum(erdos-norm-extension, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(erdos-space, nyikos-diamond-dowker)
    axioms:
    - diamond
  - recipe: sum(franklin-rajagopalan-power, indiscrete-pair)
    axioms:
    - tower-number-aleph-one
  - recipe: sum(nyikos-diamond-dowker, plane)
    axioms:
    - diamond
  - recipe: sum(nyikos-diamond-dowker, rationals)
    axioms:
    - diamond
  - recipe: sum(sum(erdos-norm-extension, nyikos-diamond-dowker), unit-interval)
    axioms:
    - diamond
  - recipe: sum(suslin-cantor-cone, indiscrete-pair)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-cantor-cone, unit-interval)
    axioms:
    - binary-souslin-tree
  - recipe: sum(suslin-line, indiscrete-pair)
    axioms:
    - binary-souslin-tree
  - recipe: sum(todorcevic-strong-s-space, unit-interval)
    axioms:
    - bounding-number-aleph-one
  - recipe: sum(uniform-cone(franklin-rajagopalan-power), indiscrete-pair)
    axioms:
    - tower-number-aleph-one
  - recipe: sum(uniform-cone(franklin-rajagopalan-power), sierpinski-space)
    axioms:
    - tower-number-aleph-one
  - recipe: sum(uniform-cone(franklin-rajagopalan-power), unit-interval)
    axioms:
    - tower-number-aleph-one
  - recipe: sum(uniform-cone(suslin-line), indiscrete-pair)
    axioms:
    - binary-souslin-tree
  - recipe: sum(uniform-cone(suslin-line), sierpinski-space)
    axioms:
    - binary-souslin-tree
  - recipe: sum(uniform-cone(todorcevic-strong-s-space), indiscrete-pair)
    axioms:
    - bounding-number-aleph-one
  - recipe: suslin-cantor-cone
    axioms:
    - binary-souslin-tree
  - recipe: suslin-line
    axioms:
    - binary-souslin-tree
  - recipe: todorcevic-strong-s-space
    axioms:
    - bounding-number-aleph-one
  - recipe: uniform-cone(compact-suslin-interval)
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(franklin-rajagopalan-power)
    axioms:
    - tower-number-aleph-one
  - recipe: uniform-cone(product(suslin-cantor-cone, discrete-naturals))
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(suslin-cantor-cone)
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(suslin-line)
    axioms:
    - binary-souslin-tree
  - recipe: uniform-cone(todorcevic-strong-s-space)
    axioms:
    - bounding-number-aleph-one
  - recipe: wedge(suslin-line, arcless-hereditarily-decomposable-continuum)
    axioms:
    - binary-souslin-tree
  - recipe: alexandroff-duplicate(diamond-scattered-interval-double-quotient)
    axioms: [diamond]
  - recipe: alexandroff-duplicate(diamond-scattered-interval-quotient)
    axioms: [diamond]
  - recipe: alexandroff-duplicate(punctured-fedorchuk)
    axioms: [diamond]
  - recipe: alexandroff-duplicate(small-fedorchuk)
    axioms: [diamond]
  - recipe: alexandroff-duplicate(sum(torus, punctured-fedorchuk))
    axioms: [diamond]
  - recipe: baire-lipham-cone(scattered-plane-line-quotient)
    axioms: [vidnyanszky-coanalytic-induction, ch]
  - recipe: cone-kunen-line
    axioms: [ch]
  - recipe: diamond-scattered-interval-double-quotient
    axioms: [diamond]
  - recipe: diamond-scattered-interval-quotient
    axioms: [diamond]
  - recipe: fedorchuk-compactum
    axioms: [diamond]
  - recipe: fedorchuk-duplicate
    axioms: [diamond]
  - recipe: filippov-disk
    axioms: [ch]
  - recipe: gruenhage-nyikos-zd
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: indiscrete-double(baire-lipham-cone(scattered-plane-line-quotient))
    axioms: [vidnyanszky-coanalytic-induction, ch]
  - recipe: indiscrete-double(cone-kunen-line)
    axioms: [ch]
  - recipe: indiscrete-double(diamond-scattered-interval-quotient)
    axioms: [diamond]
  - recipe: indiscrete-double(fedorchuk-compactum)
    axioms: [diamond]
  - recipe: indiscrete-double(fedorchuk-duplicate)
    axioms: [diamond]
  - recipe: indiscrete-double(filippov-disk)
    axioms: [ch]
  - recipe: indiscrete-double(gruenhage-nyikos-zd)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: indiscrete-double(luzin-comb-compact)
    axioms: [ch]
  - recipe: indiscrete-double(miller-diamond-compact-attachment)
    axioms: [diamond]
  - recipe: indiscrete-double(miller-diamond-sum-attachment)
    axioms: [diamond]
  - recipe: indiscrete-double(miller-nyikos-blowup)
    axioms: [diamond]
  - recipe: indiscrete-double(miller-todorcevic-strong-s-attachment)
    axioms: [ch]
  - recipe: indiscrete-double(mrowka-qset-compact)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: indiscrete-double(punctured-fedorchuk)
    axioms: [diamond]
  - recipe: indiscrete-double(scattered-plane-line-quotient)
    axioms: [ch]
  - recipe: indiscrete-double(sheet-lipham-port-product(sum(suslin-double-arrow, one-point-space)))
    axioms: [binary-souslin-tree, vidnyanszky-coanalytic-induction]
  - recipe: indiscrete-double(small-fedorchuk)
    axioms: [diamond]
  - recipe: indiscrete-double(sum(appert-space, fedorchuk-compactum))
    axioms: [diamond]
  - recipe: indiscrete-double(sum(cone-kunen-line, baire-space))
    axioms: [ch]
  - recipe: indiscrete-double(sum(cone-kunen-line, metric-fan))
    axioms: [ch]
  - recipe: indiscrete-double(sum(diamond-scattered-interval-quotient, open-extension(appert-space)))
    axioms: [diamond]
  - recipe: indiscrete-double(sum(fedorchuk-compactum, baire-space))
    axioms: [diamond]
  - recipe: indiscrete-double(sum(fedorchuk-compactum, either-or))
    axioms: [diamond]
  - recipe: indiscrete-double(sum(filippov-disk, unit-interval))
    axioms: [ch]
  - recipe: indiscrete-double(sum(gruenhage-nyikos-zd, baire-space))
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: indiscrete-double(sum(gruenhage-nyikos-zd, metric-fan))
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: indiscrete-double(sum(luzin-comb-compact, baire-space))
    axioms: [ch]
  - recipe: indiscrete-double(sum(luzin-comb-compact, metric-fan))
    axioms: [ch]
  - recipe: indiscrete-double(sum(luzin-compact-s-space, unit-interval))
    axioms: [ch]
  - recipe: indiscrete-double(sum(plane, fedorchuk-compactum))
    axioms: [diamond]
  - recipe: indiscrete-double(sum(punctured-fedorchuk, either-or))
    axioms: [diamond]
  - recipe: indiscrete-double(sum(small-fedorchuk, either-or))
    axioms: [diamond]
  - recipe: indiscrete-double(sum(small-fedorchuk, long-line))
    axioms: [diamond]
  - recipe: indiscrete-double(sum(suslin-double-arrow, appert-space))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(sum(suslin-double-arrow, baire-space))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(sum(suslin-double-arrow, metric-fan))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(sum(suslin-line, appert-space))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(sum(suslin-line, baire-space))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(sum(suslin-line, metric-fan))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(sum(suslin-line, network-comb))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(sum(todorcevic-strong-s-space, appert-space))
    axioms: [bounding-number-aleph-one]
  - recipe: indiscrete-double(sum(todorcevic-strong-s-space, metric-fan))
    axioms: [bounding-number-aleph-one]
  - recipe: indiscrete-double(suslin-double-arrow)
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(uniform-cone(diamond-scattered-interval-quotient))
    axioms: [diamond]
  - recipe: indiscrete-double(uniform-cone(scattered-plane-line-quotient))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(uniform-cone(kunen-ch-corson-compactum), connected-eberlein-comb))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(uniform-cone(suslin-parovicenko-zero-dim), connected-fedorchuk-compactum))
    axioms: [diamond]
  - recipe: indiscrete-loop-blowup(fedorchuk-compactum)
    axioms: [diamond]
  - recipe: indiscrete-loop-blowup(fedorchuk-duplicate)
    axioms: [diamond]
  - recipe: indiscrete-loop-blowup(mrowka-qset-compact)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: indiscrete-loop-blowup(punctured-fedorchuk)
    axioms: [diamond]
  - recipe: indiscrete-loop-blowup(small-fedorchuk)
    axioms: [diamond]
  - recipe: luzin-comb-compact
    axioms: [ch]
  - recipe: miller-diamond-compact-attachment
    axioms: [diamond]
  - recipe: miller-diamond-sum-attachment
    axioms: [diamond]
  - recipe: miller-nyikos-blowup
    axioms: [diamond]
  - recipe: miller-todorcevic-strong-s-attachment
    axioms: [ch]
  - recipe: mrowka-qset-compact
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: punctured-fedorchuk
    axioms: [diamond]
  - recipe: scattered-plane-line-quotient
    axioms: [ch]
  - recipe: scattered-plane-two-line-quotient
    axioms: [ch]
  - recipe: sheet-lipham-port-product(sum(suslin-double-arrow, one-point-space))
    axioms: [binary-souslin-tree, vidnyanszky-coanalytic-induction]
  - recipe: small-fedorchuk
    axioms: [diamond]
  - recipe: sum(appert-space, fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(cone-kunen-line, baire-space)
    axioms: [ch]
  - recipe: sum(cone-kunen-line, metric-fan)
    axioms: [ch]
  - recipe: sum(diamond-scattered-interval-double-quotient, deleted-ordinal-square)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, double-arrow-square)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, fort-uncountable)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, franklin-rajagopalan-plank)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, franklin-rajagopalan-point)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, novak-space)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, omega-one-power)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, rational-sequence-compactification)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, stone-cech-naturals)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, stone-cech-remainder)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, sum(franklin-rajagopalan-point, novak-space))
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, tychonoff-plank)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, vaughan-space)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, circle)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, deleted-ordinal-square)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, double-arrow-square)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, fort-uncountable)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, franklin-rajagopalan-plank)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, indiscrete-pair-open-extension)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, metric-fan)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, novak-space)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, omega-one-power)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, open-extension(appert-space))
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, rational-sequence-compactification)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, sierpinski-space)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, stone-cech-naturals)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, stone-cech-remainder)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, tychonoff-plank)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, vaughan-space)
    axioms: [diamond]
  - recipe: sum(fedorchuk-compactum, baire-space)
    axioms: [diamond]
  - recipe: sum(fedorchuk-compactum, closed-long-ray)
    axioms: [diamond]
  - recipe: sum(fedorchuk-compactum, compact-clopen-transversal)
    axioms: [diamond]
  - recipe: sum(fedorchuk-compactum, complete-erdos-space)
    axioms: [diamond]
  - recipe: sum(fedorchuk-compactum, deleted-integer)
    axioms: [diamond]
  - recipe: sum(fedorchuk-compactum, discrete-naturals)
    axioms: [diamond]
  - recipe: sum(fedorchuk-compactum, either-or)
    axioms: [diamond]
  - recipe: sum(fedorchuk-compactum, indiscrete-pair-open-extension)
    axioms: [diamond]
  - recipe: sum(fedorchuk-compactum, sierpinski-space)
    axioms: [diamond]
  - recipe: sum(filippov-disk, deleted-integer)
    axioms: [ch]
  - recipe: sum(filippov-disk, discrete-ordinal-limit-successors)
    axioms: [ch]
  - recipe: sum(filippov-disk, real-line)
    axioms: [ch]
  - recipe: sum(filippov-disk, unit-interval)
    axioms: [ch]
  - recipe: sum(gruenhage-nyikos-zd, baire-space)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: sum(gruenhage-nyikos-zd, compact-clopen-transversal)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: sum(gruenhage-nyikos-zd, complete-erdos-space)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: sum(gruenhage-nyikos-zd, deleted-integer)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: sum(gruenhage-nyikos-zd, discrete-naturals)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: sum(gruenhage-nyikos-zd, metric-fan)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: sum(indiscrete-double(fedorchuk-compactum), long-line)
    axioms: [diamond]
  - recipe: sum(indiscrete-double(fedorchuk-compactum), omega-one)
    axioms: [diamond]
  - recipe: sum(indiscrete-double(small-fedorchuk), omega-one)
    axioms: [diamond]
  - recipe: sum(luzin-comb-compact, baire-space)
    axioms: [ch]
  - recipe: sum(luzin-comb-compact, deleted-integer)
    axioms: [ch]
  - recipe: sum(luzin-comb-compact, metric-fan)
    axioms: [ch]
  - recipe: sum(luzin-comb-compact, real-line)
    axioms: [ch]
  - recipe: sum(luzin-compact-s-space, unit-interval)
    axioms: [ch]
  - recipe: sum(nsv-gamma-n-compact, unit-interval)
    axioms: [martins-axiom-aleph-one, nsv-tower]
  - recipe: sum(plane, fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(punctured-fedorchuk, deleted-integer)
    axioms: [diamond]
  - recipe: sum(punctured-fedorchuk, discrete-naturals)
    axioms: [diamond]
  - recipe: sum(punctured-fedorchuk, double-pointed-reals)
    axioms: [diamond]
  - recipe: sum(punctured-fedorchuk, either-or)
    axioms: [diamond]
  - recipe: sum(punctured-fedorchuk, indiscrete-pair-open-extension)
    axioms: [diamond]
  - recipe: sum(punctured-fedorchuk, real-line)
    axioms: [diamond]
  - recipe: sum(punctured-fedorchuk, sierpinski-space)
    axioms: [diamond]
  - recipe: sum(scattered-plane-line-quotient, circle)
    axioms: [ch]
  - recipe: sum(small-fedorchuk, circle)
    axioms: [diamond]
  - recipe: sum(small-fedorchuk, compact-clopen-transversal)
    axioms: [diamond]
  - recipe: sum(small-fedorchuk, complete-erdos-space)
    axioms: [diamond]
  - recipe: sum(small-fedorchuk, deleted-integer)
    axioms: [diamond]
  - recipe: sum(small-fedorchuk, double-pointed-reals)
    axioms: [diamond]
  - recipe: sum(small-fedorchuk, either-or)
    axioms: [diamond]
  - recipe: sum(small-fedorchuk, indiscrete-pair-open-extension)
    axioms: [diamond]
  - recipe: sum(small-fedorchuk, long-line)
    axioms: [diamond]
  - recipe: sum(small-fedorchuk, metric-fan)
    axioms: [diamond]
  - recipe: sum(small-fedorchuk, real-line)
    axioms: [diamond]
  - recipe: sum(small-fedorchuk, sierpinski-space)
    axioms: [diamond]
  - recipe: sum(sum(diamond-scattered-interval-double-quotient, tychonoff-plank), novak-space)
    axioms: [diamond]
  - recipe: sum(sum(diamond-scattered-interval-quotient, tychonoff-plank), novak-space)
    axioms: [diamond]
  - recipe: sum(suslin-double-arrow, appert-space)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-double-arrow, baire-space)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-double-arrow, compact-clopen-transversal)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-double-arrow, complete-erdos-space)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-double-arrow, deleted-integer)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-double-arrow, discrete-naturals)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-double-arrow, metric-fan)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-line, appert-space)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-line, baire-space)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-line, bernstein-connected-set)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-line, countable-power(double-pointed-reals))
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-line, discrete-ordinal-limit-successors)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-line, doubled-discrete-reals)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-line, metric-fan)
    axioms: [binary-souslin-tree]
  - recipe: sum(suslin-line, network-comb)
    axioms: [binary-souslin-tree]
  - recipe: sum(todorcevic-strong-s-space, appert-space)
    axioms: [bounding-number-aleph-one]
  - recipe: sum(todorcevic-strong-s-space, compact-clopen-transversal)
    axioms: [bounding-number-aleph-one]
  - recipe: sum(todorcevic-strong-s-space, metric-fan)
    axioms: [bounding-number-aleph-one]
  - recipe: sum(torus, fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(torus, punctured-fedorchuk)
    axioms: [diamond]
  - recipe: suslin-double-arrow
    axioms: [binary-souslin-tree]
  - recipe: uniform-cone(diamond-scattered-interval-quotient)
    axioms: [diamond]
  - recipe: uniform-cone(scattered-plane-line-quotient)
    axioms: [ch]
  - recipe: uniform-cone(sum(sum(suslin-line, indiscrete-pair), appert-space))
    axioms: [binary-souslin-tree]
  - recipe: uniform-cone(sum(suslin-double-arrow, deleted-integer))
    axioms: [binary-souslin-tree]
  - recipe: uniform-cone(sum(suslin-line, appert-space))
    axioms: [binary-souslin-tree]
  - recipe: uniform-cone(sum(suslin-line, baire-space))
    axioms: [binary-souslin-tree]
  - recipe: uniform-cone(sum(suslin-line, bernstein-connected-set))
    axioms: [binary-souslin-tree]
  - recipe: uniform-cone(sum(suslin-line, countable-power(deleted-integer)))
    axioms: [binary-souslin-tree]
  - recipe: uniform-cone(sum(suslin-line, countable-power(double-pointed-reals)))
    axioms: [binary-souslin-tree]
  - recipe: uniform-cone(sum(suslin-line, indiscrete-double(network-comb)))
    axioms: [binary-souslin-tree]
  - recipe: uniform-cone(sum(suslin-line, network-comb))
    axioms: [binary-souslin-tree]
  - recipe: wedge(uniform-cone(kunen-ch-corson-compactum), connected-eberlein-comb)
    axioms: [ch]
  - recipe: wedge(uniform-cone(suslin-parovicenko-zero-dim), connected-fedorchuk-compactum)
    axioms: [diamond]
  - recipe: wedge(network-comb, suslin-line)
    axioms: [binary-souslin-tree]
  - recipe: wedge(infinite-broom, suslin-line)
    axioms: [binary-souslin-tree]
  - recipe: wedge(butterfly-space, suslin-line)
    axioms: [binary-souslin-tree]
  - recipe: wedge(suslin-cantor-cone, network-comb)
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(wedge(network-comb, suslin-line))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(wedge(infinite-broom, suslin-line))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(wedge(butterfly-space, suslin-line))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(wedge(suslin-cantor-cone, network-comb))
    axioms: [binary-souslin-tree]
  - recipe: wedge(closed-ray-omega-one, suslin-line)
    axioms: [binary-souslin-tree]
  - recipe: wedge(bernstein-connected-set, suslin-line)
    axioms: [binary-souslin-tree]
  - recipe: wedge(indiscrete-pair-open-extension, suslin-line)
    axioms: [binary-souslin-tree]
  - recipe: wedge(open-extension(appert-space), suslin-line)
    axioms: [binary-souslin-tree]
  - recipe: wedge(open-extension(closed-long-ray), suslin-line)
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(wedge(bernstein-connected-set, suslin-line))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(wedge(open-extension(appert-space), suslin-line))
    axioms: [binary-souslin-tree]
  - recipe: indiscrete-double(wedge(open-extension(closed-long-ray), suslin-line))
    axioms: [binary-souslin-tree]
  - recipe: franklin-rajagopalan-space
    axioms: [ch]
  - recipe: indiscrete-double(franklin-rajagopalan-space)
    axioms: [ch]
  - recipe: indiscrete-loop-blowup(franklin-rajagopalan-space)
    axioms: [ch]
  - recipe: wedge(filippov-disk, real-line)
    axioms: [ch]
  - recipe: wedge(cone-kunen-line, real-line)
    axioms: [ch]
  - recipe: wedge(cone-kunen-line, cp-delta-set)
    axioms: [ch]
  - recipe: wedge(cone-kunen-line, network-comb)
    axioms: [ch]
  - recipe: wedge(luzin-comb-compact, real-line)
    axioms: [ch]
  - recipe: product(luzin-comb-compact, real-line)
    axioms: [ch]
  - recipe: wedge(cone-kunen-line, butterfly-space)
    axioms: [ch]
  - recipe: wedge(luzin-comb-compact, infinite-broom)
    axioms: [ch]
  - recipe: wedge(luzin-comb-compact, butterfly-space)
    axioms: [ch]
  - recipe: product(double-pointed-reals, filippov-disk)
    axioms: [ch]
  - recipe: wedge(miller-biconnected-set, luzin-comb-compact)
    axioms: [ch]
  - recipe: wedge(irrational-coordinate-plane, luzin-comb-compact)
    axioms: [ch]
  - recipe: wedge(arcless-hereditarily-decomposable-continuum, cone-kunen-line)
    axioms: [ch]
  - recipe: wedge(miller-todorcevic-strong-s-attachment, attached-dispersion-fan)
    axioms: [ch]
  - recipe: wedge(arcless-hereditarily-decomposable-continuum, luzin-comb-compact)
    axioms: [ch]
  - recipe: wedge(miller-todorcevic-strong-s-attachment, indiscrete-pair-open-extension)
    axioms: [ch]
  - recipe: wedge(open-extension(appert-space), miller-todorcevic-strong-s-attachment)
    axioms: [ch]
  - recipe: indiscrete-double(wedge(cone-kunen-line, real-line))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(cone-kunen-line, cp-delta-set))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(cone-kunen-line, network-comb))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(luzin-comb-compact, real-line))
    axioms: [ch]
  - recipe: indiscrete-double(product(luzin-comb-compact, real-line))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(cone-kunen-line, butterfly-space))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(luzin-comb-compact, infinite-broom))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(luzin-comb-compact, butterfly-space))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(miller-biconnected-set, luzin-comb-compact))
    axioms: [ch]
  - recipe: kolmogorov-quotient(indiscrete-loop-blowup(franklin-rajagopalan-space))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(irrational-coordinate-plane, luzin-comb-compact))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(arcless-hereditarily-decomposable-continuum, cone-kunen-line))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(arcless-hereditarily-decomposable-continuum, luzin-comb-compact))
    axioms: [ch]
  - recipe: indiscrete-double(wedge(open-extension(appert-space), miller-todorcevic-strong-s-attachment))
    axioms: [ch]
  - recipe: wedge(long-circle, wedge(cone-kunen-line, real-line))
    axioms: [ch]
  - recipe: wedge(connected-eberlein-comb, wedge(luzin-comb-compact, real-line))
    axioms: [ch]
  - recipe: product(connected-eberlein-comb, wedge(luzin-comb-compact, real-line))
    axioms: [ch]
  - recipe: wedge(uniform-cone(cofinite-naturals), wedge(filippov-disk, real-line))
    axioms: [ch]
  - recipe: wedge(open-extension-cofinite-naturals, wedge(filippov-disk, real-line))
    axioms: [ch]
  - recipe: wedge(indiscrete-loop-blowup(long-circle), wedge(cone-kunen-line, real-line))
    axioms: [ch]
  - recipe: wedge(open-extension(bernstein-connected-set), wedge(filippov-disk, real-line))
    axioms: [ch]
  - recipe: wedge(uniform-cone(pathless-circle-limit-cube), wedge(filippov-disk, real-line))
    axioms: [ch]
  - recipe: wedge(arcless-hereditarily-decomposable-continuum, wedge(cone-kunen-line, real-line))
    axioms: [ch]
  - recipe: wedge(arcless-hereditarily-decomposable-continuum, wedge(luzin-comb-compact, real-line))
    axioms: [ch]
  - recipe: product(indiscrete-double(connected-eberlein-comb), wedge(luzin-comb-compact, real-line))
    axioms: [ch]
  - recipe: product(uniform-cone(pathless-circle-limit-cube), product(double-pointed-reals, filippov-disk))
    axioms: [ch]
  - recipe: wedge(product(circle-two-origins, cone-lexicographic-square), wedge(luzin-comb-compact, real-line))
    axioms: [ch]
  - recipe: wedge(uniform-cone(seq-compact-non-urysohn-hausdorff), wedge(arcless-hereditarily-decomposable-continuum, cone-kunen-line))
    axioms: [ch]
  - recipe: wedge(wedge(closed-half-plane, rationals-open-extension), wedge(arcless-hereditarily-decomposable-continuum, cone-kunen-line))
    axioms: [ch]
  - recipe: wedge(wedge(closed-half-plane, rationals-open-extension), wedge(arcless-hereditarily-decomposable-continuum, luzin-comb-compact))
    axioms: [ch]
  - recipe: wedge(fedorchuk-stalk-dup-full, cone-kunen-line)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, cone-kunen-line)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, small-fedorchuk)
    axioms: [diamond]
  - recipe: wedge(rationals-open-extension, fedorchuk-stalk-dup-full)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, luzin-comb-compact)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, suslin-cantor-cone)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, fedorchuk-duplicate)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, suslin-double-arrow)
    axioms: [diamond]
  - recipe: wedge(connected-fedorchuk-compactum, rationals-open-extension)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, luzin-compact-s-space)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, fedorchuk-compactum)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, fedorchuk-duplicate)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, suslin-double-arrow)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, luzin-compact-s-space)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-quotient, ostaszewski-compactification)
    axioms: [diamond]
  - recipe: sum(diamond-scattered-interval-double-quotient, ostaszewski-compactification)
    axioms: [diamond]
  - recipe: indiscrete-double(wedge(fedorchuk-stalk-dup-full, cone-kunen-line))
    axioms: [diamond]
  - recipe: uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone))
    axioms: [diamond]
  - recipe: indiscrete-double(sum(diamond-scattered-interval-quotient, cone-kunen-line))
    axioms: [diamond]
  - recipe: indiscrete-double(wedge(rationals-open-extension, fedorchuk-stalk-dup-full))
    axioms: [diamond]
  - recipe: indiscrete-double(sum(diamond-scattered-interval-quotient, luzin-comb-compact))
    axioms: [diamond]
  - recipe: indiscrete-double(sum(diamond-scattered-interval-quotient, suslin-cantor-cone))
    axioms: [diamond]
  - recipe: indiscrete-double(wedge(connected-fedorchuk-compactum, rationals-open-extension))
    axioms: [diamond]
  - recipe: wedge(long-line, wedge(fedorchuk-stalk-dup-full, cone-kunen-line))
    axioms: [diamond]
  - recipe: wedge(long-line, wedge(rationals-open-extension, fedorchuk-stalk-dup-full))
    axioms: [diamond]
  - recipe: wedge(indiscrete-loop-blowup(long-line), wedge(fedorchuk-stalk-dup-full, cone-kunen-line))
    axioms: [diamond]
  - recipe: wedge(indiscrete-loop-blowup(long-line), wedge(rationals-open-extension, fedorchuk-stalk-dup-full))
    axioms: [diamond]
  - recipe: wedge(uniform-cone(seq-compact-non-urysohn-hausdorff), wedge(fedorchuk-stalk-dup-full, cone-kunen-line))
    axioms: [diamond]
  - recipe: wedge(long-line, uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(long-circle, uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(closed-long-ray, uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(suslin-cantor-cone, uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(closed-ray-omega-one, uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: product(indiscrete-naturals, uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(fedorchuk-stalk-dup-full, uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(lexicographic-hilbert-cube, uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(open-extension(appert-space), uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(indiscrete-pair-open-extension, uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(indiscrete-loop-blowup(long-line), uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(indiscrete-loop-blowup(long-circle), uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(indiscrete-loop-blowup(closed-long-ray), uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(wedge(closed-long-ray, rationals-open-extension), uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(indiscrete-loop-blowup(lexicographic-hilbert-cube), uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(wedge(closed-long-ray, indiscrete-pair-open-extension), uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)))
    axioms: [diamond]
  - recipe: wedge(uniform-cone(sum(diamond-scattered-interval-quotient, suslin-cantor-cone)), wedge(rationals-open-extension, fedorchuk-stalk-dup-full))
    axioms: [diamond]
  - recipe: product(pseudo-arc, indiscrete-double(uniform-cone(franklin-rajagopalan-power)))
    axioms: [tower-number-aleph-one]
  - recipe: wedge(mixed-ray, uniform-cone(sum(todorcevic-strong-s-space, appert-space)))
    axioms: [bounding-number-aleph-one]
  - recipe: wedge(indiscrete-pair-open-extension, uniform-cone(sum(todorcevic-strong-s-space, appert-space)))
    axioms: [bounding-number-aleph-one]
  - recipe: wedge(uniform-cone(mrowka-qset), cone-mrowka-qset)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: wedge(uniform-cone(mrowka-qset), one-point-open-extension)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: wedge(uniform-cone(mrowka-qset), indiscrete-pair-open-extension)
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: indiscrete-double(wedge(uniform-cone(mrowka-qset), cone-mrowka-qset))
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: wedge(indiscrete-loop-blowup(arcless-hereditarily-decomposable-continuum), wedge(cone-mrowka-qset, real-line))
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: wedge(wedge(indiscrete-pair-open-extension, topologists-sine-curve-chain), wedge(cone-mrowka-qset, real-line))
    axioms: [martins-axiom-sigma-centred, ~ch]
  - recipe: wedge(uniform-cone(todorcevic-strong-s-space), wedge(luzin-comb-compact, real-line))
    axioms: [ch]
  - recipe: wedge(uniform-cone(franklin-rajagopalan-power), wedge(arcless-hereditarily-decomposable-continuum, luzin-comb-compact))
    axioms: [ch]
---
This work-in-progress collection considers twenty-six properties together, organised into four groups:

- nine separation properties: [T₀](../properties/t0.md), [T₁](../properties/t1.md),
  [Hausdorff](../properties/t2.md), [Urysohn](../properties/urysohn.md),
  [regular](../properties/regular.md), [completely regular](../properties/completely-regular.md),
  [normal](../properties/normal.md), [completely normal](../properties/completely-normal.md) and
  [perfectly normal](../properties/perfectly-normal.md);
- seven connectedness and disconnectedness properties: [connected](../properties/connected.md),
  [path connected](../properties/path-connected.md), [locally connected](../properties/locally-connected.md),
  [locally path connected](../properties/locally-path-connected.md),
  [totally disconnected](../properties/totally-disconnected.md),
  [totally separated](../properties/totally-separated.md) and
  [zero-dimensional](../properties/zero-dimensional.md);
- five countability and metrizability properties:
  [first countable](../properties/first-countable.md),
  [second countable](../properties/second-countable.md),
  [separable](../properties/separable.md), [Lindelöf](../properties/lindelof.md) and
  [metrizable](../properties/metrizable.md);
- five compactness properties: [compact](../properties/compact.md),
  [σ-compact](../properties/sigma-compact.md),
  [countably compact](../properties/countably-compact.md),
  [sequentially compact](../properties/sequentially-compact.md) and
  [weakly locally compact](../properties/weakly-locally-compact.md).

Implications among these twenty-six properties restrict every topological space to a cover of
5,220 candidate combinations.

## Examples in ZFC and conditional examples

In ZFC, 4,074 of the 5,220 candidate combinations are realised by the examples listed below,
built from individual spaces using [disjoint sums](../operators/sum.md),
[products](../operators/product.md), [closed-point wedge sums](../operators/wedge.md),
[uniform-height cones](../operators/uniform-cone.md),
[indiscrete loop blow-ups](../operators/indiscrete-loop-blowup.md),
[indiscrete doubles](../operators/indiscrete-double.md),
[graphs with pathless edges](../operators/pathless-graph.md),
[open extensions](../operators/open-extension.md),
[closed extensions](../operators/closed-extension.md),
[Alexandroff duplicates](../operators/alexandroff-duplicate.md),
[countable powers](../operators/countable-power.md) and
[indiscrete tail blow-ups](../operators/indiscrete-tail-blowup.md).

A further 317 combinations have examples under additional assumptions.
For instance, the [Fedorchuk compactum](../spaces/fedorchuk-compactum/index.md)
under [diamond](../axioms/diamond.md) and the
[Filippov disk](../spaces/filippov-disk/index.md) under
[CH](../axioms/ch.md) supply compact examples. Disjoint sums let us vary
connectedness while preserving the compactness properties common to the summands.

[Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md)
excludes 168 combinations. In 72 of them a perfectly normal
$\sigma$-compact space would have to be nonseparable, contradicting
[hereditary separability](../theorems/ma-aleph-one-sigma-compact-perfectly-normal-implies-hereditarily-separable.md).
A further 20 require a nonseparable regular first countable space whose
subspaces are all Lindelöf, but under this axiom
[such a space is separable](../theorems/ma-aleph-one-regular-first-countable-hereditarily-lindelof-implies-separable.md).
The other 76 require a countably compact regular space which is not compact
and in which every closed set is a $G_\delta$. Martin’s axiom at $\aleph_1$
makes the [tower number](../axioms/tower-number-aleph-one.md) larger than
$\aleph_1$, and then
[every such space is compact](../theorems/countably-compact-regular-gdelta-tower-implies-compact.md).

The [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md) together
exclude 68 more combinations, in which a compact completely normal space
[would fail to be sequentially compact](../theorems/pfa-tower-compact-completely-normal-implies-sequentially-compact.md).

For 101 of these 236 combinations there is also an example under another
assumption.

## Status of the classification

All 50 metrizable combinations have examples. One of these is the disjoint sum
of the [dense segment fan](../spaces/dense-segment-fan/index.md) and the
[circle](../spaces/circle/index.md). This sum is disconnected, locally
connected and $\sigma$-compact. It fails local path connectedness and weak
local compactness.

Of the 5,220 candidate combinations, 829 have no example here, including
499 that require countable compactness without compactness. A gap in this
classification may have a known answer in the literature.
