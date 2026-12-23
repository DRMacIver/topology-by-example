/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GroupableSubcovers
public import TopologyByExample.Theorems.TinyBundle002
import Mathlib.Data.Nat.Nth
import all TopologyByExample.Theorems.CoverGames

/-!
# Groupable ω-subcovers from Hurewicz finite powers

If every finite power of an ω-Lindelöf space is Hurewicz, then every open ω-cover of the space has a
groupable ω-subcover. List a countable ω-subcover. For each `k`, the tails of the list cover the
`k`th power, and the Hurewicz property bounds how far one must look in a tail. One function
dominates the bounds for all `k`, and iterating it cuts the list into the required blocks.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- For every sequence of countable open covers some finite initial parts of the covers cover each
point in all sufficiently late rounds. -/
def BoundedCovers (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → ℕ → Set X, (∀ m i, IsOpen (U m i)) → (∀ m x, ∃ i, x ∈ U m i) →
    ∃ b : ℕ → ℕ, ∀ x, ∀ᶠ m in atTop, ∃ i ≤ b m, x ∈ U m i

/-- In a Hurewicz space, finite initial parts of countable open covers can be chosen so that every
point is covered in all sufficiently late rounds. -/
theorem Hurewicz.exists_bound (h : Hurewicz X) (U : ℕ → ℕ → Set X) (ho : ∀ m i, IsOpen (U m i))
    (hc : ∀ m x, ∃ i, x ∈ U m i) : ∃ b : ℕ → ℕ, ∀ x, ∀ᶠ m in atTop, ∃ i ≤ b m, x ∈ U m i := by
  classical
  let V (m i : ℕ) : Set X := ⋃ j ∈ Finset.range (i + 1), U m j
  have hV {m i x} : x ∈ V m i ↔ ∃ j ≤ i, x ∈ U m j := by
    simp only [V, mem_iUnion₂, Finset.mem_range, Nat.lt_succ_iff, exists_prop]
  have hVm (m : ℕ) : Monotone (V m) := fun i j hij x hx ↦ by
    obtain ⟨l, hl, hx⟩ := hV.mp hx
    exact hV.mpr ⟨l, hl.trans hij, hx⟩
  let S := {m | ∀ i, V m i ≠ univ}
  have hSc (m : ℕ) (hm : m ∉ S) : ∃ i, V m i = univ := by
    simpa only [S, mem_ofPred_eq, not_forall, not_not] using hm
  choose! a ha using hSc
  rcases S.finite_or_infinite with hS | hS
  · refine ⟨a, fun x ↦ ?_⟩
    filter_upwards [(eventually_all_finite hS).mpr fun m _ ↦ eventually_ne_atTop m] with m hm
    exact hV.mp (ha m (fun h ↦ hm m h rfl) ▸ mem_univ x)
  let e := Nat.nth (· ∈ S)
  have he : StrictMono e := Nat.nth_strictMono hS
  have heS (l : ℕ) : e l ∈ S := Nat.nth_mem_of_infinite hS l
  -- simultaneous refinements of the first covers
  let D (j i : ℕ) : Set X := ⋂ l ∈ Finset.range (j + 1), V (e l) i
  have hD {j i x} : x ∈ D j i ↔ ∀ l ≤ j, x ∈ V (e l) i := by
    simp only [D, mem_iInter₂, Finset.mem_range, Nat.lt_succ_iff]
  have hDm (j : ℕ) : Monotone (D j) := fun i i' hi x hx ↦
    hD.mpr fun l hl ↦ hVm _ hi (hD.mp hx l hl)
  have hDc (j : ℕ) (x : X) : ∃ i, x ∈ D j i := by
    choose i hi using fun l ↦ hc (e l) x
    refine ⟨(Finset.range (j + 1)).sup i, hD.mpr fun l hl ↦ hV.mpr ⟨i l, ?_, hi l⟩⟩
    exact Finset.le_sup (f := i) (Finset.mem_range.mpr (Nat.lt_succ_of_le hl))
  have hDu (j i : ℕ) : D j i ≠ univ := fun hu ↦
    heS 0 i (eq_univ_of_forall fun x ↦ hD.mp (hu ▸ mem_univ x) 0 j.zero_le)
  have hcov (j : ℕ) : range (D j) ∈ openCovers X := by
    refine ⟨⟨range_nonempty _, fun x ↦ ?_, ?_⟩, ?_⟩
    · obtain ⟨i, hi⟩ := hDc j x
      exact ⟨_, mem_range_self i, hi⟩
    · rintro ⟨i, hi⟩
      exact hDu j i hi
    · rintro _ ⟨i, rfl⟩
      exact isOpen_biInter_finset fun l _ ↦ isOpen_biUnion fun m _ ↦ ho _ _
  have hsup (j : ℕ) (F : Finset (Set X)) (hF : (F : Set (Set X)) ⊆ range (D j)) :
      ∃ i, ⋃₀ (F : Set (Set X)) ⊆ D j i := by
    choose! g hg using hF
    refine ⟨F.sup g, sUnion_subset fun u hu ↦ ?_⟩
    exact (hg hu).symm.subset.trans (hDm j (Finset.le_sup (f := g) hu))
  have hno (j : ℕ) : NoFiniteSubcover (range (D j)) := fun F hF hu ↦ by
    obtain ⟨i, hi⟩ := hsup j F hF
    exact hDu j i (univ_subset_iff.mp (hu ▸ hi))
  obtain ⟨F, hF, hγ⟩ := h (fun j ↦ range (D j)) hcov hno
  let R (j : ℕ) : Set X := ⋃₀ (F j : Set (Set X))
  have hγ' := hγ.2
  -- the first set after stage `l` that did not occur before it
  have hnew (l : ℕ) : ∃ j ≥ l, ∀ i < l, R i ≠ R j := by
    by_contra! hcon
    refine hγ'.infinite (((Finset.range l).finite_toSet.image R).subset ?_)
    rintro _ ⟨j, rfl⟩
    rcases lt_or_ge j l with hj | hj
    · exact ⟨j, Finset.mem_coe.mpr (Finset.mem_range.mpr hj), rfl⟩
    · obtain ⟨i, hi, hij⟩ := hcon j hj
      exact ⟨i, Finset.mem_coe.mpr (Finset.mem_range.mpr hi), hij⟩
  choose ν hν hν' using hnew
  choose c hcR using fun j ↦ hsup j (F j) (hF j)
  let b (m : ℕ) : ℕ := if m ∈ S then c (ν (Nat.count (· ∈ S) m)) else a m
  refine ⟨b, fun x ↦ ?_⟩
  have hfin : {l | x ∉ R (ν l)}.Finite := by
    have hm := hγ'.finite_missing x
    choose! i₀ hi₀ using fun (W : Set X) (hW : W ∈ range R) ↦ hW
    obtain ⟨N, hN⟩ := (hm.image i₀).bddAbove
    refine (finite_le_nat N).subset fun l hl ↦ ?_
    have hW : R (ν l) ∈ range R := mem_range_self _
    refine le_trans ?_ (hN ⟨R (ν l), ⟨hW, hl⟩, rfl⟩)
    by_contra! hlt
    exact hν' l _ hlt (hi₀ _ hW)
  obtain ⟨N, hN⟩ := hfin.bddAbove
  filter_upwards [eventually_gt_atTop (e N)] with m hm
  by_cases hmS : m ∈ S
  · let l := Nat.count (· ∈ S) m
    have hl : e l = m := Nat.nth_count hmS
    have hNl : N < l := he.lt_iff_lt.mp (hl.symm ▸ hm)
    have hx : x ∈ R (ν l) := by
      by_contra hx
      exact (hN hx).not_gt hNl
    have hx' := hD.mp (hcR _ hx) l (hν l)
    rw [hl] at hx'
    simpa only [b, ite_eq_left hmS] using hV.mp hx'
  · simpa only [b, ite_eq_right hmS] using hV.mp (ha m hmS ▸ mem_univ x)

/-- An ω-Lindelöf space whose finite powers have bounded selections from countable open covers has
groupable ω-subcovers. -/
theorem OmegaChooseGroupable.of_boundedCovers_powers (hl : CoverGames.CountableSubcover .omega X)
    (h : ∀ k : ℕ, BoundedCovers (Fin k → X)) : OmegaChooseGroupable X := by
  classical
  intro U hU
  obtain ⟨V, hVU, hVc, hVcov⟩ := hl.out U (by
    refine ⟨hU.1.nonempty, hU.1.isOpen, fun _ ↦ hU.1.not_univ, fun s hs ↦ ?_⟩
    have hs' : s.Finite := hs
    simpa only [hs'.coe_toFinset] using hU.2.finite_subset hs'.toFinset)
  have hV : V ∈ omegaCovers X := mem_omegaCovers_of_forall_finset_subset
    (fun v hv ↦ hU.1.isOpen v (hVU hv)) (fun h ↦ hU.1.not_univ (hVU h))
    fun s ↦ hVcov s s.finite_toSet
  have hav := fun (s : Finset X) (A : Set (Set X)) (hA : A.Finite) ↦ hV.2.finite_subset_avoid s hA
  have hinf : V.Infinite := fun hf ↦ by
    obtain ⟨u, hu, -⟩ := hav ∅ V hf
    exact hu.2 hu.1
  have := hinf.to_subtype
  have := hVc.to_subtype
  obtain ⟨_⟩ := nonempty_denumerable V
  let v (n : ℕ) : Set X := (Denumerable.eqv V).symm n
  have hvinj : Function.Injective v := Subtype.val_injective.comp (Denumerable.eqv V).symm.injective
  have hvV (n : ℕ) : v n ∈ V := ((Denumerable.eqv V).symm n).property
  have htail (s : Finset X) (m : ℕ) : ∃ i, (s : Set X) ⊆ v (m + i) := by
    obtain ⟨u, hu, hs⟩ := hav s (v '' Iio m) ((finite_Iio m).image v)
    obtain ⟨n, hn⟩ : ∃ n, v n = u := ⟨Denumerable.eqv V ⟨u, hu.1⟩, by simp [v]⟩
    have hmn : m ≤ n := not_lt.mp fun h ↦ hu.2 ⟨n, h, hn⟩
    exact ⟨n - m, by rwa [Nat.add_sub_cancel' hmn, hn]⟩
  have hb (k : ℕ) := h k (fun m i ↦ {x | ∀ j, x j ∈ v (m + i)})
    (fun m i ↦ by
      rw [ofPred_forall]
      exact isOpen_iInter_of_finite fun j ↦
        (hU.1.isOpen _ (hVU (hvV (m + i)))).preimage (continuous_apply j))
    (fun m x ↦ by
      obtain ⟨i, hi⟩ := htail (Finset.univ.image x) m
      exact ⟨i, fun j ↦ hi (by simp)⟩)
  choose b hb using hb
  let g (m : ℕ) : ℕ := m + (Finset.range (m + 1)).sup fun k ↦ b k m
  let t : ℕ → ℕ := Nat.rec 0 fun _ m ↦ g m + 1
  have ht (n : ℕ) : g (t n) < t (n + 1) := Nat.lt_succ_self _
  have hg (m : ℕ) : m ≤ g m := Nat.le_add_right _ _
  have htm : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ (hg _).trans_lt (ht n)
  have hd {i j : ℕ} (hij : i < j) :
      Disjoint (v '' Icc (t i) (g (t i))) (v '' Icc (t j) (g (t j))) := by
    refine (disjoint_image_iff hvinj).mpr (Set.disjoint_left.mpr fun n hn hn' ↦ ?_)
    exact absurd (hn.2.trans_lt (ht i)) (not_lt.mpr ((htm.monotone hij).trans hn'.1))
  refine omegaGroupable_of_blocks hU (fun n ↦ v '' Icc (t n) (g (t n)))
    (fun n ↦ ⟨(finite_Icc _ _).image v, ⟨_, t n, ⟨le_rfl, hg _⟩, rfl⟩, ?_⟩)
    (fun i j hij ↦ (lt_or_gt_of_ne hij).elim hd fun h ↦ (hd h).symm) fun s ↦ ?_
  · rintro _ ⟨m, -, rfl⟩
    exact hVU (hvV m)
  have hs := (hb s.card fun j ↦ (s.equivFin.symm j : X)).and (eventually_ge_atTop s.card)
  filter_upwards [htm.tendsto_atTop.eventually hs] with n ⟨⟨i, hi, hx⟩, hn⟩
  refine ⟨_, ⟨t n + i, ⟨Nat.le_add_right _ _, Nat.add_le_add_left (hi.trans ?_) _⟩, rfl⟩,
    fun x hxs ↦ ?_⟩
  · exact Finset.le_sup (f := fun k ↦ b k (t n)) (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))
  · simpa using hx (s.equivFin ⟨x, hxs⟩)

/-- An ω-Lindelöf space with Hurewicz finite powers has groupable ω-subcovers. -/
theorem OmegaChooseGroupable.of_hurewicz_powers (hl : CoverGames.CountableSubcover .omega X)
    (h : ∀ k : ℕ, Hurewicz (Fin k → X)) : OmegaChooseGroupable X :=
  .of_boundedCovers_powers hl fun k ↦ (h k).exists_bound

end TopologyByExample.SelectionPrinciples
