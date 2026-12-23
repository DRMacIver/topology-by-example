/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PairedSpace
public import TopologyByExample.Theorems.LayeredTopology
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.LayerBases
import TopologyByExample.Theorems.Separation

/-!
# Pairs of points in a layered topology

Let `X` be a regular Hausdorff space, `P` a partially ordered set, `σ` an involution of `X` and `ℓ`
a function from `X` to `P`. We assume that `σ` and `ℓ` have the following two properties.

* Any two injective sequences `a` and `b` in `X` and any `p` in `P` admit a free ultrafilter along
  which `a` converges to a point `z` and `b` to `σ z`, where `ℓ z = ℓ (σ z) = p`.
* For any nonempty open sets `U` and `V` and any `p` and `q` in `P` there is a point `z` in `U` with
  `σ z` in `V`, `ℓ z = p` and `ℓ (σ z) = q`.

In both cases `z` can be chosen outside a given countable set.

Then `σ` is a pairing of the layered topology given by `ℓ`. The space of its orbits is strongly
connected, and it is countably compact if `P` has a least element. Its convergent sequences are
eventually constant, its compact sets are finite, and no countable set has a totally disconnected
complement. The space is meagre if `P` is countable without maximal elements. It is semiregular if
`P` is separative.

## Main definitions

* `TopologyByExample.LayeredPairing`: an involution and a function with the property above.
* `TopologyByExample.LayeredPairing.Space`: the space of orbits.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace Cardinal

namespace TopologyByExample

/-- The space of pairs of a semiregular space is semiregular if different points have disjoint
closed neighbourhoods. -/
theorem Paired.semiregularSpace_of_t25 {Z : Type*} [TopologicalSpace Z] [T25Space Z]
    [SemiregularSpace Z] {P : Pairing Z} : SemiregularSpace (Paired P) := by
  refine .of_nhds fun q A hA ↦ ?_
  obtain ⟨U, hU, hq, h⟩ := mem_nhds_iff.1 hA
  obtain ⟨a, rfl⟩ := mk_surjective q
  have ha := mk_mem_inside.1 hq
  -- A neighbourhood of the orbit that contains the interior of its closure.
  obtain ⟨O, hO, haO, haO', hOU⟩ : ∃ O : Set Z, IsOpen O ∧ a ∈ O ∧ P.partner a ∈ O ∧
      interior (closure O) ⊆ U := by
    have reg (z : Z) (W : Set Z) (hW : W ∈ 𝓝 z) : ∃ V ⊆ W, z ∈ V ∧ interior (closure V) = V := by
      obtain ⟨V, hV, hz, hVW⟩ := SemiregularSpace.isTopologicalBasis.mem_nhds_iff.1 hW
      exact ⟨V, hVW, hz, hV⟩
    by_cases hne : a = P.partner a
    · obtain ⟨V, hVU, haV, hV⟩ := reg a U (hU.mem_nhds ha.1)
      exact ⟨V, hV ▸ isOpen_interior, haV, hne ▸ haV, hV.symm ▸ hVU⟩
    obtain ⟨S, hS, hSo, T, hT, hTo, hd⟩ := exists_open_nhds_disjoint_closure hne
    obtain ⟨V, hVU, haV, hV⟩ := reg a (U ∩ S) ((hU.inter hSo).mem_nhds ⟨ha.1, hS⟩)
    obtain ⟨W, hWU, haW, hW⟩ := reg _ (U ∩ T) ((hU.inter hTo).mem_nhds ⟨ha.2, hT⟩)
    have hdVW : Disjoint (closure V) (closure W) := hd.mono
      (closure_mono (hVU.trans inter_subset_right)) (closure_mono (hWU.trans inter_subset_right))
    refine ⟨V ∪ W, (hV ▸ isOpen_interior).union (hW ▸ isOpen_interior), .inl haV, .inr haW,
      fun z hz ↦ ?_⟩
    rw [closure_union] at hz
    rcases interior_subset hz with h1 | h1
    · refine (hVU (hV ▸ mem_interior.2 ⟨interior (closure V ∪ closure W) ∩ (closure W)ᶜ, ?_,
        isOpen_interior.inter isClosed_closure.isOpen_compl, hz, disjoint_left.1 hdVW h1⟩)).1
      exact fun y hy ↦ (interior_subset hy.1).resolve_right hy.2
    · refine (hWU (hW ▸ mem_interior.2 ⟨interior (closure V ∪ closure W) ∩ (closure V)ᶜ, ?_,
        isOpen_interior.inter isClosed_closure.isOpen_compl, hz, disjoint_right.1 hdVW h1⟩)).1
      exact fun y hy ↦ (interior_subset hy.1).resolve_left hy.2
  refine ⟨inside P O, (isOpen_inside hO).mem_nhds (mk_mem_inside.2 ⟨haO, haO'⟩),
    fun r hr ↦ h fun c hc ↦ hOU ?_⟩
  subst hc
  obtain ⟨T, hT, hcT, hTO⟩ := mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hr)
  refine mem_interior.2 ⟨T, fun d hd ↦ ?_, hT, hcT c rfl⟩
  by_contra hn
  have hD : IsOpen (T \ closure O) := hT.sdiff isClosed_closure
  obtain ⟨z, hz, hz'⟩ := P.dense _ _ hD hD ⟨d, hd, hn⟩ ⟨d, hd, hn⟩
  obtain ⟨s, hs, hs'⟩ := mem_closure_iff.1 (hTO (mk_mem_inside.2 ⟨hz.1, hz'.1⟩)) _
    (isOpen_inside hD) (mk_mem_inside.2 ⟨hz, hz'⟩)
  obtain ⟨d, rfl⟩ := mk_surjective s
  exact (hs d rfl).2 (subset_closure (hs' d rfl))

/-- An infinite space has as many pairs as points. -/
theorem Paired.mk_eq_mk_base {Z : Type*} [TopologicalSpace Z] {P : Pairing Z} (h : ℵ₀ < #Z) :
    #(Paired P) = #Z := by
  refine le_antisymm (mk_le_of_surjective mk_surjective) ?_
  by_contra! hlt
  have h' : #Z ≤ #(Paired P) * ℵ₀ := mk_le_mk_mul_of_mk_preimage_le (mk P) fun q : Paired P ↦ by
    obtain ⟨a, rfl⟩ := mk_surjective q
    exact ((toFinite {a, P.partner a}).countable.mono fun z hz ↦
      mk_eq_mk.1 (show mk P a = mk P z from (show mk P z = mk P a from hz).symm)).le_aleph0
  exact h'.not_gt (mul_lt_of_lt h.le hlt h)

/-- An involution `σ` and a function `ℓ` to an ordered set such that there are many points `z` for
which `z` and `σ z` are limits of two given sequences or belong to two given open sets, and for
which `ℓ z` and `ℓ (σ z)` are given. -/
structure LayeredPairing (X P : Type*) [TopologicalSpace X] where
  /-- The other point of the orbit. -/
  partner : X → X
  /-- The map is an involution. -/
  partner_partner : ∀ x, partner (partner x) = x
  /-- The layer of a point. -/
  level : X → P
  /-- Two injective sequences converge to the two points of an orbit in a given layer. -/
  exists_limit : ∀ a b : ℕ → X, Function.Injective a → Function.Injective b → ∀ p : P,
    ∀ D : Set X, D.Countable → ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ cofinite ∧ ∃ z ∉ D,
      level z = p ∧ level (partner z) = p ∧ Tendsto a u (𝓝 z) ∧ Tendsto b u (𝓝 (partner z))
  /-- Two nonempty open sets contain the points of an orbit with given layers. -/
  exists_pair : ∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty → ∀ p q : P,
    ∀ D : Set X, D.Countable → ∃ z ∉ D, z ∈ U ∧ partner z ∈ V ∧ level z = p ∧
      level (partner z) = q

namespace LayeredPairing

variable {X P : Type*} [TopologicalSpace X]

/-- The involution is injective. -/
theorem partner_injective (R : LayeredPairing X P) : Function.Injective R.partner := fun x y h ↦ by
  rw [← R.partner_partner x, h, R.partner_partner]

/-- The level function is spread. -/
instance spread (R : LayeredPairing X P) : Spread R.level := by
  refine ⟨fun s hs p ↦ ?_⟩
  let e := hs.natEmbedding
  have he : Function.Injective fun n ↦ (e n).val := Subtype.val_injective.comp e.injective
  obtain ⟨u, hu, z, -, hz, -, h, -⟩ := R.exists_limit _ _ he he p ∅ countable_empty
  refine ⟨z, hz, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
  have hf : {n | (e n).val = z}.Finite :=
    Set.Subsingleton.finite fun m hm n hn ↦ he (hm.trans hn.symm)
  obtain ⟨n, h1, h2⟩ := ((h.eventually_mem hU).and (hu hf.compl_mem_cofinite)).exists
  exact ⟨_, ⟨h1, (e n).property⟩, h2⟩

/-- The space `X` has no isolated points. -/
theorem perfectSpace [Nonempty P] (R : LayeredPairing X P) : PerfectSpace X := by
  refine perfectSpace_iff_forall_not_isolated.2 fun x ↦ ?_
  rw [← mem_closure_iff_nhdsWithin_neBot, mem_closure_iff]
  intro U hU hx
  have p : P := Classical.arbitrary P
  obtain ⟨z, hz, hzU, -⟩ := R.exists_pair U U hU hU ⟨x, hx⟩ ⟨x, hx⟩ p p {x} (countable_singleton x)
  exact ⟨z, hzU, hz⟩

variable [T2Space X] [RegularSpace X] [PerfectSpace X]

omit [RegularSpace X] in
/-- A neighbourhood contains an injective sequence. -/
theorem exists_injective_mem {A : Set X} {x : X} (hA : A ∈ 𝓝 x) :
    ∃ a : ℕ → X, Function.Injective a ∧ ∀ n, a n ∈ A := by
  have := (infinite_of_mem_nhds x hA).to_subtype
  exact ⟨fun n ↦ (Infinite.natEmbedding A n).val,
    Subtype.val_injective.comp (Infinite.natEmbedding A).injective, fun n ↦ Subtype.property _⟩

variable [PartialOrder P] (R : LayeredPairing X P)

/-- The involution as a pairing of the layered topology. -/
def pairing : Pairing (Layered R.level) where
  partner x := ⟨R.partner x.base⟩
  partner_partner x := Layered.ext (R.partner_partner x.base)
  dense U V hU hV hUn hVn := by
    obtain ⟨x, hx⟩ := hUn
    obtain ⟨y, hy⟩ := hVn
    obtain ⟨A, hA, hxA, hAU⟩ := hU x hx
    obtain ⟨B, hB, hyB, hBV⟩ := hV y hy
    obtain ⟨z, -, hzA, hzB, h1, h2⟩ := R.exists_pair A B hA hB ⟨_, hxA⟩ ⟨_, hyB⟩
      (R.level x.base) (R.level y.base) ∅ countable_empty
    exact ⟨⟨z⟩, hAU _ hzA (ge_of_eq h1), hBV _ hzB (ge_of_eq h2)⟩

/-- The space of the orbits. -/
abbrev Space := Paired R.pairing

/-- The orbit of a point. -/
def orbit (x : X) : R.Space := Paired.mk R.pairing ⟨x⟩

omit [T2Space X] [RegularSpace X] [PerfectSpace X] in
/-- Every element of the space is an orbit. -/
theorem orbit_surjective : Function.Surjective R.orbit := fun q ↦ by
  obtain ⟨⟨x⟩, rfl⟩ := Paired.mk_surjective q
  exact ⟨x, rfl⟩

omit [T2Space X] [RegularSpace X] [PerfectSpace X] in
/-- Two points have the same orbit if they are equal or partners. -/
theorem orbit_eq_orbit {x y : X} : R.orbit x = R.orbit y ↔ y = x ∨ y = R.partner x := by
  refine Paired.mk_eq_mk.trans (or_congr ?_ ?_) <;>
    exact ⟨fun h ↦ congrArg Layered.base h, fun h ↦ Layered.ext h⟩

omit [T2Space X] [RegularSpace X] [PerfectSpace X] in
/-- A point and its partner have the same orbit. -/
@[simp] theorem orbit_partner (x : X) : R.orbit (R.partner x) = R.orbit x :=
  Paired.mk_partner (P := R.pairing) ⟨x⟩

/-- The orbits inside a subset of `X`. -/
def inside (U : Set X) : Set R.Space := Paired.inside R.pairing (Layered.base ⁻¹' U)

omit [T2Space X] [RegularSpace X] [PerfectSpace X] in
/-- An orbit lies inside a set if both points belong to it. -/
theorem orbit_mem_inside {U : Set X} {x : X} :
    R.orbit x ∈ R.inside U ↔ x ∈ U ∧ R.partner x ∈ U := Paired.mk_mem_inside

omit [T2Space X] [RegularSpace X] [PerfectSpace X] in
/-- The orbits inside an open set form an open set. -/
theorem isOpen_inside {U : Set X} (hU : IsOpen U) : IsOpen (R.inside U) :=
  Paired.isOpen_inside (hU.preimage Layered.continuous_base)

/-- The space of orbits is not empty. -/
instance [Nonempty X] : Nonempty R.Space := ‹Nonempty X›.map R.orbit

/-- Different points of an open set of `X` give a pair of different orbits. -/
instance [Nonempty X] : Nontrivial R.Space := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have hi : (univ : Set X).Infinite := infinite_of_mem_nhds x univ_mem
  obtain ⟨y, -, hy⟩ := hi.exists_notMem_finite (toFinite {x, R.partner x})
  exact ⟨R.orbit x, R.orbit y, fun h ↦ hy (R.orbit_eq_orbit.1 h)⟩

omit [RegularSpace X] in
/-- Two points do not have disjoint closed neighbourhoods. -/
theorem not_t25Space [Nonempty X] : ¬T25Space R.Space := Paired.not_t25Space

omit [RegularSpace X] [PerfectSpace X] in
/-- The space is countably compact if the ordered set has a least element. -/
theorem countablyCompactSpace {o : P} (ho : ∀ p, o ≤ p) : CountablyCompactSpace R.Space := by
  refine isCountablyCompact_univ_iff.1
    (isCountablyCompact_iff_infinite_subset_has_accPt.2 fun B _ hB ↦ ?_)
  let e := hB.natEmbedding
  choose a ha using fun n ↦ R.orbit_surjective (e n).val
  have hinj : Function.Injective a := fun m n h ↦
    e.injective (Subtype.ext ((ha m).symm.trans ((congrArg R.orbit h).trans (ha n))))
  obtain ⟨u, hu, z, -, hz, hz', h1, h2⟩ := R.exists_limit a (fun n ↦ R.partner (a n)) hinj
    (R.partner_injective.comp hinj) o ∅ countable_empty
  refine ⟨R.orbit z, mem_univ _, accPt_iff_nhds.2 fun A hA ↦ ?_⟩
  obtain ⟨U, hU, hq, hUA⟩ := Paired.mem_nhds_iff.1 hA
  have hq' := Paired.mk_mem_inside.1 hq
  obtain ⟨V, hV, hzV, hVU⟩ := hU _ hq'.1
  obtain ⟨W, hW, hzW, hWU⟩ := hU _ hq'.2
  have hf : {n | (e n).val = R.orbit z}.Finite :=
    Set.Subsingleton.finite fun m hm n hn ↦ e.injective (Subtype.ext (hm.trans hn.symm))
  obtain ⟨n, ⟨h3, h4⟩, h5⟩ := (((h1.eventually_mem (hV.mem_nhds hzV)).and
    (h2.eventually_mem (hW.mem_nhds hzW))).and
    (hu hf.compl_mem_cofinite)).exists
  refine ⟨(e n).val, ⟨hUA (ha n ▸ Paired.mk_mem_inside.2 ⟨?_, ?_⟩), (e n).property⟩, h5⟩
  · exact hVU ⟨a n⟩ h3 (hz.le.trans (ho _))
  · exact hWU ⟨R.partner (a n)⟩ h4 (hz'.le.trans (ho _))

omit [PerfectSpace X] in
/-- Convergent sequences are eventually constant. -/
theorem sequentiallyDiscreteSpace [Nonempty P] : SequentiallyDiscreteSpace R.Space := by
  refine ⟨fun u q hu ↦ ?_⟩
  obtain ⟨c, rfl⟩ := R.orbit_surjective q
  let E : Set X := {z | R.orbit z ≠ R.orbit c ∧ ∃ n, R.orbit z = u n}
  have key : ∀ U : Set X, IsOpen U → c ∈ U → R.partner c ∈ U → (E \ U).Finite := by
    intro U hU hc hc'
    obtain ⟨N, hN⟩ := eventually_atTop.1
      (hu ((R.isOpen_inside hU).mem_nhds (R.orbit_mem_inside.2 ⟨hc, hc'⟩)))
    refine (((finite_lt_nat N).image u).preimage' (f := R.orbit) fun r _ ↦ ?_).subset
      fun z hz ↦ ?_
    · obtain ⟨a, rfl⟩ := R.orbit_surjective r
      exact (toFinite {a, R.partner a}).subset fun z hz ↦
        R.orbit_eq_orbit.1 (show R.orbit a = R.orbit z from (mem_singleton_iff.1 hz).symm)
    · obtain ⟨⟨-, n, hn⟩, hzU⟩ := hz
      refine ⟨n, ?_, hn.symm⟩
      by_contra hn'
      exact hzU (R.orbit_mem_inside.1 (hn ▸ hN n (not_lt.1 hn') : R.orbit z ∈ R.inside U)).1
  have hE : E.Finite := by
    by_contra hE
    let e := Set.Infinite.natEmbedding E hE
    have he : Function.Injective fun n ↦ (e n).val := Subtype.val_injective.comp e.injective
    have p : P := Classical.arbitrary P
    obtain ⟨v, hv, z, hzc, -, -, hz, -⟩ := R.exists_limit _ _ he he p {c, R.partner c}
      (toFinite _).countable
    obtain ⟨A, hA, hAc, hAc'⟩ := exists_mem_nhds_isClosed_subset
      ((toFinite {c, R.partner c}).isClosed.isOpen_compl.mem_nhds hzc)
    have hf := key Aᶜ hAc.isOpen_compl (fun h ↦ hAc' h (.inl rfl)) fun h ↦ hAc' h (.inr rfl)
    have hf' : {n | (e n).val ∈ A}.Finite :=
      (hf.preimage he.injOn).subset fun n hn ↦ ⟨(e n).property, fun h ↦ h hn⟩
    obtain ⟨n, h, h'⟩ := ((hz.eventually_mem hA).and (hv hf'.compl_mem_cofinite)).exists
    exact h' h
  filter_upwards [hu ((R.isOpen_inside hE.isClosed.isOpen_compl).mem_nhds
    (R.orbit_mem_inside.2 ⟨fun h ↦ h.1 rfl, fun h ↦ h.1 (R.orbit_partner c)⟩))] with n hn
  by_contra hne
  obtain ⟨z, hz⟩ := R.orbit_surjective (u n)
  exact (R.orbit_mem_inside.1 (hz ▸ hn : R.orbit z ∈ R.inside Eᶜ)).1 ⟨hz ▸ hne, n, hz⟩

omit [PerfectSpace X] in
/-- Limits of the points of orbits in a compact set. -/
theorem orbit_mem_of_isCompact {K : Set R.Space} (hK : IsCompact K) {a : ℕ → X}
    (ha : ∀ n, R.orbit (a n) ∈ K) {u : Ultrafilter ℕ} {z : X} (hz : Tendsto a u (𝓝 z)) :
    R.orbit z ∈ K ∧ ∀ U : Set X, IsOpen U → z ∈ U → R.partner z ∈ U →
      ∀ᶠ n in (u : Filter ℕ), R.partner (a n) ∈ U := by
  obtain ⟨q, hq, hu⟩ := hK.ultrafilter_le_nhds (u.map fun n ↦ R.orbit (a n))
    (tendsto_principal.2 (.of_forall ha))
  obtain ⟨c, rfl⟩ := R.orbit_surjective q
  have key (U : Set X) (hU : IsOpen U) (hc : c ∈ U) (hc' : R.partner c ∈ U) :
      ∀ᶠ n in (u : Filter ℕ), a n ∈ U ∧ R.partner (a n) ∈ U := by
    have := hu ((R.isOpen_inside hU).mem_nhds (R.orbit_mem_inside.2 ⟨hc, hc'⟩))
    exact Eventually.mono (f := (u : Filter ℕ)) this fun n hn ↦ R.orbit_mem_inside.1 hn
  have hzc : z = c ∨ z = R.partner c := by
    by_contra hn
    obtain ⟨A, hA, hAc, hAc'⟩ := exists_mem_nhds_isClosed_subset
      ((toFinite {c, R.partner c}).isClosed.isOpen_compl.mem_nhds hn)
    obtain ⟨n, h, h'⟩ := ((hz.eventually_mem hA).and (key Aᶜ hAc.isOpen_compl
      (fun h ↦ hAc' h (.inl rfl)) fun h ↦ hAc' h (.inr rfl))).exists
    exact h'.1 h
  refine ⟨R.orbit_eq_orbit.2 hzc ▸ hq, fun U hU h1 h2 ↦ ?_⟩
  rcases hzc with rfl | rfl
  · exact (key U hU h1 h2).mono fun n h ↦ h.2
  · exact (key U hU (R.partner_partner c ▸ h2) h1).mono fun n h ↦ h.2

/-- Compact sets are finite. -/
theorem anticompactSpace [Nonempty P] : AnticompactSpace R.Space := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hi
  let e := Set.Infinite.natEmbedding K hi
  have p : P := Classical.arbitrary P
  choose a ha using fun n ↦ R.orbit_surjective (e n).val
  have hinj : Function.Injective a := fun m n h ↦
    e.injective (Subtype.ext ((ha m).symm.trans ((congrArg R.orbit h).trans (ha n))))
  -- Infinitely many of the points avoid some nonempty open set.
  obtain ⟨A, hA, hAn, hAi⟩ : ∃ A : Set X, IsOpen A ∧ A.Nonempty ∧ {n | a n ∉ A}.Infinite := by
    obtain ⟨A, B, hA, hB, h0, h1, hd⟩ := t2_separation (hinj.ne zero_ne_one)
    by_cases h : {n | a n ∉ A}.Infinite
    · exact ⟨A, hA, ⟨_, h0⟩, h⟩
    refine ⟨B, hB, ⟨_, h1⟩, fun h' ↦ infinite_univ (((not_infinite.1 h).union h').subset ?_)⟩
    intro n _
    by_cases hn : a n ∈ A
    · exact .inr (disjoint_left.1 hd hn)
    · exact .inl hn
  obtain ⟨x, hx⟩ := hAn
  obtain ⟨A', hA', hAc, hAA⟩ := exists_mem_nhds_isClosed_subset (hA.mem_nhds hx)
  obtain ⟨c, hc, hcA⟩ := exists_injective_mem hA'
  let k := hAi.natEmbedding
  have hk : Function.Injective fun n ↦ a (k n).val :=
    hinj.comp (Subtype.val_injective.comp k.injective)
  -- There are infinitely many orbits in the compact set that have one point in `A'`.
  let T : Set X := {z | R.orbit z ∈ K ∧ z ∈ Aᶜ ∧ R.partner z ∈ A'}
  have hT : T.Infinite := fun hf ↦ by
    obtain ⟨u, -, z, hzT, -, -, h1, h2⟩ := R.exists_limit _ _ hk hc p T hf.countable
    refine hzT ⟨(R.orbit_mem_of_isCompact hK (fun n ↦ ?_) h1).1,
      hA.isClosed_compl.mem_of_tendsto h1 (.of_forall fun n ↦ (k n).property),
      hAc.mem_of_tendsto h2 (.of_forall hcA)⟩
    exact ha _ ▸ (e _).property
  let t := hT.natEmbedding
  have ht : Function.Injective fun n ↦ (t n).val := Subtype.val_injective.comp t.injective
  obtain ⟨u, -, z, -, -, -, h1, h2⟩ := R.exists_limit _ _ ht ht p ∅ countable_empty
  have hz : z ∈ A'ᶜ := fun h ↦ hA.isClosed_compl.mem_of_tendsto h1
    (.of_forall fun n ↦ (t n).property.2.1) (hAA h)
  obtain ⟨n, hn⟩ := ((R.orbit_mem_of_isCompact hK (fun n ↦ (t n).property.1) h1).2 A'ᶜ
    hAc.isOpen_compl hz (by rwa [tendsto_nhds_unique h2 h1])).exists
  exact hn (t n).property.2.2

/-- Some set of fixed points in the layer of `o` has another such point in its closure that is not
in the closure of any of its countable subsets. -/
def HasFixedLimit {X P : Type*} [TopologicalSpace X] (R : LayeredPairing X P) (o : P) : Prop :=
  ∃ (A : Set X) (x : X), x ∈ closure A ∧ (∀ C ⊆ A, C.Countable → x ∉ closure C) ∧
    ∀ y ∈ insert x A, R.partner y = y ∧ R.level y = o

omit [T2Space X] [RegularSpace X] [PerfectSpace X] in
/-- The space is not countably tight if there is a set of fixed points in the lowest layer as in
`HasFixedLimit`. -/
theorem not_countablyTightSpace {o : P} (ho : ∀ p, o ≤ p) (h : R.HasFixedLimit o) :
    ¬CountablyTightSpace R.Space := by
  obtain ⟨A, x, hx, hA, h⟩ := h
  intro hT
  have hcl : R.orbit x ∈ closure (R.orbit '' A) := by
    refine mem_closure_iff_nhds.2 fun B hB ↦ ?_
    obtain ⟨U, hU, hq, hUB⟩ := Paired.mem_nhds_iff.1 hB
    obtain ⟨V, hV, hxV, hVU⟩ := hU _ (Paired.mk_mem_inside.1 hq).1
    obtain ⟨y, hyV, hyA⟩ := mem_closure_iff.1 hx V hV hxV
    have hy : (⟨y⟩ : Layered R.level) ∈ U :=
      hVU _ hyV ((h x (mem_insert _ _)).2.le.trans (ho _))
    refine ⟨R.orbit y, hUB (Paired.mk_mem_inside.2 ⟨hy, ?_⟩), mem_image_of_mem _ hyA⟩
    have he : R.pairing.partner ⟨y⟩ = ⟨y⟩ := Layered.ext (h y (mem_insert_of_mem _ hyA)).1
    rwa [he]
  obtain ⟨C, hCA, hC, hxC⟩ := hT.out _ _ hcl
  have hCc : {y ∈ A | R.orbit y ∈ C}.Countable := by
    refine countable_of_injective_of_countable_image (f := R.orbit) (fun y hy z hz hyz ↦ ?_)
      (hC.mono (by rintro _ ⟨y, hy, rfl⟩; exact hy.2))
    have := R.orbit_eq_orbit.1 hyz
    rw [(h y (mem_insert_of_mem _ hy.1)).1, or_self] at this
    exact this.symm
  have hn := hA {y ∈ A | R.orbit y ∈ C} (fun y hy ↦ hy.1) hCc
  obtain ⟨_, hq, hqC⟩ := mem_closure_iff_nhds.1 hxC _
    ((R.isOpen_inside isClosed_closure.isOpen_compl).mem_nhds (R.orbit_mem_inside.2
      ⟨hn, (h x (mem_insert _ _)).1.symm ▸ hn⟩))
  obtain ⟨y, hyA, rfl⟩ := hCA hqC
  exact (R.orbit_mem_inside.1 hq).1 (subset_closure ⟨hyA, hqC⟩)

omit [T2Space X] [RegularSpace X] [PerfectSpace X] in
/-- No countable set has a totally disconnected complement. -/
theorem not_hasCountableDispersionSet [Nonempty X] : ¬HasCountableDispersionSet R.Space := by
  have : Nonempty (Layered R.level) := ‹Nonempty X›.map Layered.mk
  have hun : Uncountable (Layered R.level) := by
    rw [← not_countable_iff]
    intro hc
    obtain ⟨x⟩ := this
    obtain ⟨z, hz, -⟩ := R.exists_pair _ _ isOpen_univ isOpen_univ ⟨x.base, trivial⟩
      ⟨x.base, trivial⟩ (R.level x.base) (R.level x.base) _
      ((countable_univ (α := Layered R.level)).image Layered.base)
    exact hz ⟨⟨z⟩, trivial, rfl⟩
  refine Paired.not_hasCountableDispersionSet fun D hD U V hU hV ⟨x, hx⟩ ⟨y, hy⟩ ↦ ?_
  obtain ⟨A, hA, hxA, hAU⟩ := hU x hx
  obtain ⟨B, hB, hyB, hBV⟩ := hV y hy
  obtain ⟨z, hzD, hzA, hzB, h1, h2⟩ := R.exists_pair A B hA hB ⟨_, hxA⟩ ⟨_, hyB⟩
    (R.level x.base) (R.level y.base) _ (hD.image Layered.base)
  exact ⟨⟨z⟩, hAU _ hzA (ge_of_eq h1), hBV _ hzB (ge_of_eq h2), fun h ↦ hzD ⟨_, h, rfl⟩⟩

/-! ### Chain condition, separability and cardinality -/

omit [T2Space X] [RegularSpace X] [PerfectSpace X] [PartialOrder P] in
/-- The space has as many points as `X`. -/
theorem mk_space [PartialOrder P] (h : ℵ₀ < #X) :
    #R.Space = #X := by
  have he : #(Layered R.level) = #X := mk_congr (Layered.equiv R.level)
  exact (Paired.mk_eq_mk_base (he.symm ▸ h)).trans he

/-- The countable chain condition passes from `X` to the space. -/
theorem ccc [Countable P] (hX : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) (S : Set (Set R.Space))
    (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable :=
  Paired.ccc (Layered.ccc hX) S hS hd

omit [T2Space X] [RegularSpace X] [PerfectSpace X] in
/-- The orbits inside a nonempty open set. -/
theorem nonempty_inside [Nonempty P] {U : Set X} (hU : IsOpen U) (hn : U.Nonempty) :
    (R.inside U).Nonempty := by
  have p : P := Classical.arbitrary P
  obtain ⟨z, -, hz, hz', -⟩ := R.exists_pair U U hU hU hn hn p p _ countable_empty
  exact ⟨R.orbit z, R.orbit_mem_inside.2 ⟨hz, hz'⟩⟩

omit [T2Space X] [RegularSpace X] [PerfectSpace X] in
/-- An uncountable family of disjoint open sets of `X` gives one in the space. -/
theorem exists_uncountable_family [Nonempty P] {ι : Type*} [Uncountable ι] {U : ι → Set X}
    (hU : ∀ i, IsOpen (U i) ∧ (U i).Nonempty) (hd : Pairwise (Function.onFun Disjoint U)) :
    ∃ S : Set (Set R.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) ∧ S.PairwiseDisjoint id ∧
      ¬S.Countable := by
  have hdis {i j : ι} (h : i ≠ j) : Disjoint (R.inside (U i)) (R.inside (U j)) := by
    refine disjoint_left.2 fun q hq hq' ↦ ?_
    obtain ⟨x, rfl⟩ := R.orbit_surjective q
    exact disjoint_left.1 (hd h) (R.orbit_mem_inside.1 hq).1 (R.orbit_mem_inside.1 hq').1
  have hne (i : ι) := R.nonempty_inside (hU i).1 (hU i).2
  refine ⟨range fun i ↦ R.inside (U i), ?_, ?_, fun hc ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨R.isOpen_inside (hU i).1, hne i⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact hdis fun h ↦ hij (h ▸ rfl)
  · have := hc.to_subtype
    refine not_countable (α := ι) (Function.Injective.countable
      (f := rangeFactorization fun i ↦ R.inside (U i)) fun i j hij ↦ ?_)
    replace hij := congrArg Subtype.val hij
    by_contra h
    have := hdis h
    rw [show R.inside (U i) = R.inside (U j) from hij, disjoint_self] at this
    exact (hne j).ne_empty this

omit [T2Space X] [RegularSpace X] [PerfectSpace X] in
/-- The space is separable if `X` has a countable `π`-base. -/
theorem separableSpace [Countable P] [hX : CountablePiWeight X] :
    SeparableSpace R.Space := by
  obtain ⟨B, ⟨hB, hBr⟩, hBc⟩ := hX.out
  have := hBc.to_subtype
  choose z _ hz hz' h1 h2 using fun i : B × P ↦ R.exists_pair _ _ (hB _ i.1.property).1
    (hB _ i.1.property).1 (hB _ i.1.property).2 (hB _ i.1.property).2 i.2 i.2 _ countable_empty
  refine ⟨range fun i ↦ R.orbit (z i), countable_range _, dense_iff_inter_open.2 ?_⟩
  rintro G hG ⟨q, hq⟩
  obtain ⟨U, hU, hqU, hUG⟩ := hG q hq
  obtain ⟨x, rfl⟩ := R.orbit_surjective q
  obtain ⟨V, hV, hxV, hVU⟩ := hU _ (Paired.mk_mem_inside.1 hqU).1
  obtain ⟨b, hb, hbV⟩ := hBr V hV ⟨_, hxV⟩
  let i : B × P := (⟨b, hb⟩, R.level x)
  exact ⟨_, hUG (Paired.mk_mem_inside.2 ⟨hVU _ (hbV (hz i)) (h1 i).ge,
    hVU _ (hbV (hz' i)) (h2 i).ge⟩), mem_range_self i⟩

omit [T2Space X] [RegularSpace X] [PerfectSpace X] in
/-- If the space is separable, then so is `X`. -/
theorem separableSpace_base [Nonempty P] [SeparableSpace R.Space] : SeparableSpace X := by
  obtain ⟨D, hD, hDd⟩ := exists_countable_dense R.Space
  refine ⟨R.orbit ⁻¹' D, ?_, dense_iff_inter_open.2 fun U hU hn ↦ ?_⟩
  · refine (hD.biUnion (t := fun q _ ↦ R.orbit ⁻¹' {q}) fun q _ ↦ ?_).mono
      fun z hz ↦ mem_biUnion (x := R.orbit z) hz rfl
    obtain ⟨a, rfl⟩ := R.orbit_surjective q
    exact (toFinite {a, R.partner a}).countable.mono fun z hz ↦
      R.orbit_eq_orbit.1 (show R.orbit a = R.orbit z from (mem_singleton_iff.1 hz).symm)
  · obtain ⟨q, hq, hqD⟩ := hDd.inter_open_nonempty _ (R.isOpen_inside hU) (R.nonempty_inside hU hn)
    obtain ⟨x, rfl⟩ := R.orbit_surjective q
    exact ⟨x, (R.orbit_mem_inside.1 hq).1, hqD⟩

/-! ### Semiregularity -/

/-- The space is semiregular if the ordered set is separative. -/
theorem semiregularSpace (hP : ∀ p q : P, ¬p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬r ≤ s) :
    SemiregularSpace R.Space := by
  have : SemiregularSpace (Layered R.level) := Layered.semiregular hP
  have : T25Space (Layered R.level) :=
    T25Space.of_injective_continuous Layered.base_injective Layered.continuous_base
  exact Paired.semiregularSpace_of_t25

/-- The space is not semiregular if some element has a common upper bound with every element
and is not below all of them. -/
theorem not_semiregularSpace [Nonempty X] {o p : P} (hp : ¬p ≤ o)
    (h : ∀ r, ∃ s, p ≤ s ∧ r ≤ s) : ¬SemiregularSpace R.Space := by
  intro hs
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨z, -, -, -, hz, hz'⟩ := R.exists_pair _ _ isOpen_univ isOpen_univ ⟨x, trivial⟩
    ⟨x, trivial⟩ p p _ countable_empty
  let W : Set (Layered R.level) := {y | y.base ∈ (Set.univ : Set X) ∧ p ≤ R.level y.base}
  have hW : IsOpen W := Layered.isOpen_above (ℓ := R.level) isOpen_univ p
  have hzW : R.orbit z ∈ Paired.inside R.pairing W :=
    Paired.mk_mem_inside.2 ⟨⟨trivial, hz.ge⟩, ⟨trivial, hz'.ge⟩⟩
  obtain ⟨G, hG, hzG, hGW⟩ := hs.isTopologicalBasis.exists_subset_of_mem_open hzW
    (Paired.isOpen_inside (P := R.pairing) hW)
  have hGo : IsOpen G := by
    rw [← show interior (closure G) = G from hG]
    exact isOpen_interior
  obtain ⟨U, hU, hzU, hUG⟩ := Paired.mem_nhds_iff.1 (hGo.mem_nhds hzG)
  obtain ⟨V, hV, hzV, hVU⟩ := hU _ (Paired.mk_mem_inside.1 hzU).1
  -- Every orbit inside `V` lies in the closure of `G`.
  have hVG : R.inside V ⊆ G := by
    have hcl : R.inside V ⊆ closure G := fun q hq ↦ by
      obtain ⟨y, rfl⟩ := R.orbit_surjective q
      refine closure_mono hUG (Paired.mem_closure_inside hU (Layered.mem_closure_iff'.2
        fun A hA hyA ↦ ?_))
      obtain ⟨s, hs, hs'⟩ := h (R.level y)
      obtain ⟨w, ⟨hwA, hwV⟩, hw⟩ := Layered.exists_mem_layer (ℓ := R.level) (hA.inter hV)
        ⟨y, hyA, (R.orbit_mem_inside.1 hq).1⟩ s
      exact ⟨⟨w⟩, hVU _ hwV (hz.le.trans (hs.trans hw.ge)), hwA, hs'.trans hw.ge⟩
    have hG' : interior (closure G) = G := hG
    exact (interior_maximal hcl (R.isOpen_inside hV)).trans hG'.le
  obtain ⟨y, -, hy, hy', hyo, -⟩ := R.exists_pair V V hV hV ⟨z, hzV⟩ ⟨z, hzV⟩ o o _ countable_empty
  have := (Paired.mk_mem_inside.1 (hGW (hVG (R.orbit_mem_inside.2 ⟨hy, hy'⟩)))).1
  exact hp (this.2.trans hyo.le)

/-! ### Category -/

/-- The space is meagre if the ordered set is countable without maximal elements. -/
theorem isMeagre_univ [Countable P] [NoMaxOrder P] : IsMeagre (univ : Set R.Space) :=
  Paired.isMeagre_univ Layered.meagre

/-- The space is of the second category if there is only one layer. -/
theorem not_isMeagre_univ {X P : Type} [TopologicalSpace X] [RegularSpace X]
    [PartialOrder P] (R : LayeredPairing X P) [Nonempty X] [Nonempty P]
    [Subsingleton P] :
    ¬IsMeagre (univ : Set R.Space) := fun h ↦ by
  have p : P := Classical.arbitrary P
  obtain ⟨S, hS, hSc, hSu⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  obtain ⟨N, hN⟩ : ∃ N : ℕ → Set R.Space,
      (∀ n, IsNowhereDense (N n)) ∧ ⋃ n, N n = Set.univ := by
    have hne : S.Nonempty := by
      by_contra h0
      rw [not_nonempty_iff_eq_empty.1 h0, sUnion_empty] at hSu
      exact (hSu (mem_univ (R.orbit (Classical.arbitrary X)))).elim
    obtain ⟨N, rfl⟩ := hSc.exists_eq_range hne
    exact ⟨N, fun n ↦ hS _ (mem_range_self n), univ_subset_iff.1 (sUnion_range N ▸ hSu)⟩
  let T := {V : Set X // IsOpen V ∧ V.Nonempty}
  have step (n : ℕ) (V : T) : ∃ W : T, closure W.val ⊆ V.val ∧
      Disjoint (R.inside W.val) (N n) := by
    obtain ⟨V, hV, hVn⟩ := V
    have hd : (R.inside V \ closure (N n)).Nonempty := by
      by_contra h0
      have hsub := sdiff_eq_empty.1 (not_nonempty_iff_eq_empty.1 h0)
      obtain ⟨q, hq⟩ := R.nonempty_inside hV hVn
      have := interior_maximal hsub (R.isOpen_inside hV) hq
      rw [hN.1 n] at this
      exact this
    obtain ⟨q, hq, hqN⟩ := hd
    obtain ⟨U, hU, hqU, hUN⟩ := Paired.mem_nhds_iff.1
      ((isClosed_closure (s := N n)).isOpen_compl.mem_nhds hqN)
    obtain ⟨x, rfl⟩ := R.orbit_surjective q
    obtain ⟨U', hU', hxU', hUU⟩ := hU _ (Paired.mk_mem_inside.1 hqU).1
    obtain ⟨A, hA, hAc, hAU⟩ := exists_mem_nhds_isClosed_subset
      ((hU'.inter hV).mem_nhds ⟨hxU', (R.orbit_mem_inside.1 hq).1⟩)
    have hW : closure (interior A) ⊆ U' ∩ V := (hAc.closure_interior_subset).trans hAU
    refine ⟨⟨interior A, isOpen_interior, x, mem_interior_iff_mem_nhds.2 hA⟩,
      hW.trans inter_subset_right, disjoint_left.2 fun p hp hpN ↦ ?_⟩
    refine hUN (Paired.inside_mono (fun y hy ↦ ?_) hp) (subset_closure hpN)
    exact hUU y (hW (subset_closure hy)).1 (Subsingleton.elim _ _).le
  choose W hWs hWd using step
  let V : ℕ → T := fun n ↦ Nat.rec ⟨univ, isOpen_univ, univ_nonempty⟩ (fun n V ↦ W n V) n
  have hanti : Antitone fun n ↦ (V n).val :=
    antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hWs n (V n))
  -- Choose points of the open sets one after the other, all different.
  obtain ⟨a, ha, haV⟩ : ∃ a : ℕ → X, Function.Injective a ∧
      ∀ n, a n ∈ (V n).val ∧ R.partner (a n) ∈ (V n).val := by
    refine exists_injective_choice (fun n ↦ {z | z ∈ (V n).val ∧ R.partner z ∈ (V n).val})
      fun n ↦ ?_
    rw [mk_nat]
    refine infinite_iff.1 (Set.Infinite.to_subtype fun hf ↦ ?_)
    obtain ⟨hV, hVn⟩ := (V n).property
    obtain ⟨z, hz, h1, h2, -⟩ := R.exists_pair _ _ hV hV hVn hVn p p _ hf.countable
    exact hz ⟨h1, h2⟩
  obtain ⟨u, hu, z, -, -, -, hz, hz'⟩ := R.exists_limit a (fun n ↦ R.partner (a n)) ha
    (R.partner_injective.comp ha) p ∅ countable_empty
  have hlarge (n : ℕ) : ∀ᶠ m in (u : Filter ℕ), n ≤ m :=
    (hu.trans Nat.cofinite_eq_atTop.le) (eventually_ge_atTop n)
  have hmem (n : ℕ) : R.orbit z ∈ R.inside (V n).val := by
    refine R.orbit_mem_inside.2 ⟨hWs n (V n) ?_, hWs n (V n) ?_⟩
    · refine mem_closure_of_tendsto hz ?_
      filter_upwards [hlarge (n + 1)] with m hm using hanti hm (haV m).1
    · refine mem_closure_of_tendsto hz' ?_
      filter_upwards [hlarge (n + 1)] with m hm using hanti hm (haV m).2
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hN.2 ▸ mem_univ (R.orbit z))
  exact disjoint_left.1 (hWd n (V n)) (hmem (n + 1)) hn

end LayeredPairing

end TopologyByExample
