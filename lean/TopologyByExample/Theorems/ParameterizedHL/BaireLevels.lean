/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.PrescribedHits
public import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.Lemmas

/-!
# Baire measurable tests on whole tuples

Replace the countably many colour classes by open sets on a common dense
Gδ set. At a successful level the chosen boxes must also lie in the first
finitely many open sets presenting that Gδ. Unboundedly many hits suffice
to ensure correctness on the entire perfect rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set Filter Topology TopologicalSpace PiNat

variable {d : ℕ} {D : Type} {I : Set (Set ℕ)}

private def region (p : Box d) : Set (Fin d → Path) := univ.pi fun j ↦ cone (p j)

private theorem within_open {p : Box d} {x : Fin d → Path} (hp : x ∈ region p)
    {W : Set (Fin d → Path)} (hw : IsOpen W) (hx : x ∈ W) :
    ∃ q ≤ p, region q ⊆ W := by
  have hh := hw.mem_nhds hx
  rw [nhds_pi] at hh
  obtain ⟨J, _, U, hu, hu'⟩ := Filter.mem_pi.mp hh
  have one (j : Fin d) : ∃ v ≤ p j, cone v ⊆ U j := by
    obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp (hu j)
    obtain ⟨n, hn⟩ := exists_node_in_open ((cone_open (p j)).inter ho) ⟨hp j trivial, hxv⟩
    exact ⟨node (x j) n, hn.trans inter_subset_left, hn.trans (inter_subset_right.trans hv)⟩
  choose q hq hq' using one
  exact ⟨q, hq, fun _ hy ↦ hu' (fun i _ ↦ hq' i (hy i trivial))⟩

/-- A test of a level, its finite history and the entire tuple of branches. -/
abbrev BranchTest (d : ℕ) (D : Type) := ℕ → Finset ℕ → (Fin d → Path) → D

/-- All the successful levels of a branch test for an input. -/
def branchHits (g : BranchTest d D) (P : Fin d → Set Path) (e : D) (B : Set ℕ) : Set ℕ :=
  {k ∈ B | ∀ x : Fin d → Path, (∀ j, x j ∈ P j) → g k (cut B k) x = e}

private theorem branchHits_take (g : BranchTest d D) (P : Fin d → Set Path) (e : D)
    (B : Set ℕ) (n : ℕ) : branchHits g P e (B ∩ Iio n) = branchHits g P e B ∩ Iio n := by
  ext k
  by_cases h : k < n
  · have he : cut (B ∩ Iio n) k = cut B k := by
      ext i
      simp only [mem_cut, mem_inter_iff, mem_Iio]
      exact ⟨fun t ↦ ⟨t.1, t.2.1⟩, fun t ↦ ⟨t.1, t.2, t.1.trans h⟩⟩
    simp [branchHits, he, h]
  · simp [branchHits, h]

private theorem certify [Finite D] (g : BranchTest d D)
    (hg : ∀ k t e, BaireMeasurableSet {x | g k t x = e}) :
    ∃ G : Levels d D, ∀ (B : Set ℕ) (P : Fin d → Set Path) (e : D),
      {k ∈ B | ∀ x : Fin d → Path, (∀ j, x j ∈ P j) →
        ∃ u, (∀ j, x j ∈ cone (u j)) ∧ (G k (cut B k)).holds u e}.Infinite →
      (branchHits g P e B).Infinite := by
  classical
  choose V hv he using fun k t e ↦ (hg k t e).residualEq_isOpen
  let Z := {x | ∀ k t e, g k t x = e ↔ x ∈ V k t e}
  have hz : Z ∈ residual (Fin d → Path) := by
    change ∀ᶠ x in residual _, ∀ k t e, g k t x = e ↔ x ∈ V k t e
    simp only [eventually_countable_forall]
    intro k t e
    filter_upwards [he k t e] with x hx
    exact hx
  obtain ⟨R, hr, hgδ, hd⟩ := mem_residual.mp hz
  obtain ⟨U, hu, heq⟩ := hgδ.eq_iInter_nat
  let W (k : ℕ) := ⋂ i ∈ Finset.range (k + 1), U i
  have ho (k : ℕ) : IsOpen (W k) := isOpen_biInter_finset fun i _ ↦ hu i
  let G : Levels d D := fun k t ↦ {
    holds := fun p e ↦ region p ⊆ W k ∩ V k t e
    dense := by
      intro p
      have op : IsOpen (region p) := isOpen_set_pi (toFinite univ) fun _ _ ↦ cone_open _
      choose x hx using fun j ↦ cone_nonempty (p j)
      obtain ⟨z, hzp, hzr⟩ := hd.inter_open_nonempty _ op ⟨x, fun j _ ↦ hx j⟩
      have hzw : z ∈ W k := mem_iInter₂.mpr fun i _ ↦ mem_iInter.mp (heq ▸ hzr) i
      have hzv := (hr hzr k t (g k t z)).mp rfl
      obtain ⟨q, hq, hw⟩ := within_open hzp ((ho k).inter (hv k t _)) ⟨hzw, hzv⟩
      exact ⟨q, hq, _, hw⟩
    mono := by
      intro p q e h hp x hx
      exact h fun j hj ↦ cone_mono (hp j) (hx j hj) }
  refine ⟨G, ?_⟩
  intro B P e h
  apply h.mono
  intro k hk
  refine ⟨hk.1, fun x hx ↦ ?_⟩
  have hz' : x ∈ R := by
    rw [heq]
    apply mem_iInter.mpr
    intro i
    obtain ⟨b, hb, hib⟩ := h.exists_gt i
    obtain ⟨u, hxu, hbu⟩ := hb.2 x hx
    exact mem_iInter₂.mp (hbu (show x ∈ region u from fun j _ ↦ hxu j)).1 i
      (Finset.mem_range.mpr (Nat.lt_succ_of_lt hib))
  obtain ⟨u, hxu, hku⟩ := hk.2 x hx
  exact (hr hz' k (cut B k) e).mpr (hku (show x ∈ region u from fun j _ ↦ hxu j)).2

/-- The positive product theorem for tests whose colour classes have the
Baire property. All successful levels can be prescribed on a positive subset. -/
theorem DiagonalIdeal.baire_levels (h : DiagonalIdeal I) {S : Set ℕ} (hs : S ∉ I)
    [Finite D] [Nonempty D] (g : BranchTest d D)
    (hg : ∀ k t e, BaireMeasurableSet {x | g k t x = e}) :
    ∃ A ⊆ S, A ∉ I ∧ ∃ e : D, ∃ P : Fin d → Set Path, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
      PrefixSelection (branchHits g P e) A ∧
      ∃ T ⊆ A, T ∉ I ∧ ∃ θ, PrefixSelection.SectionOn (branchHits g P e) A T θ := by
  obtain ⟨G, hG⟩ := certify g hg
  obtain ⟨U, hu, hS, hp⟩ := h.support hs
  obtain ⟨R, e, hr, hR, hh⟩ := diagonal_levels G hu
  obtain ⟨A, ha, hd, ht⟩ := h.diagonal (fun n ↦ S ∩ R n)
    (fun _ _ hij ↦ inter_subset_inter_right _ (hr hij)) (fun n ↦ hp _ (inter_mem hS (hR n)))
  obtain ⟨P, hP, hb⟩ := hh A (fun hf ↦ ha (h.finite _ hf))
    ⟨hd.trans inter_subset_right, fun x hx y hy he ↦ (ht x hx y hy he).2⟩
  have sel : PrefixSelection (branchHits g P e) A :=
    ⟨fun _ _ hk ↦ hk.1, branchHits_take g P e, fun B hba hi ↦ hG B P e (hb _ hba hi)⟩
  exact ⟨A, hd.trans inter_subset_left, ha, e, P, hP, sel, sel.exists_section h ha⟩

/-- With no dependence on the earlier choices, a single positive set of
indices works everywhere on the same perfect rectangle. -/
theorem DiagonalIdeal.baire_rectangle (h : DiagonalIdeal I) {S : Set ℕ} (hs : S ∉ I)
    [Finite D] [Nonempty D] (g : ℕ → (Fin d → Path) → D)
    (hg : ∀ k e, BaireMeasurableSet {x | g k x = e}) :
    ∃ T ⊆ S, T ∉ I ∧ ∃ e : D, ∃ P : Fin d → Set Path, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
      ∀ k ∈ T, ∀ x, (∀ j, x j ∈ P j) → g k x = e := by
  let G : BranchTest d D := fun k _ ↦ g k
  obtain ⟨A, ha, _, e, P, hp, _, T, ht, hi, θ, hθ⟩ := h.baire_levels hs G (fun k _ ↦ hg k)
  refine ⟨T, ht.trans ha, hi, e, P, hp, fun k hk ↦ ?_⟩
  have hhit : k ∈ branchHits G P e (θ T) := by rwa [hθ.hits T Subset.rfl]
  exact hhit.2

private def triple (s : Set ℕ) : ℕ × ℕ × ℕ :=
  let i := sInf s
  let j := sInf (s \ {i})
  (i, j, sInf ((s \ {i}) \ {j}))

private theorem triple_eq {s : Set ℕ} {i j k : ℕ} (hij : i < j) (hjk : j < k)
    (hi : i ∈ s) (hj : j ∈ s) (hk : k ∈ s) (hs : ∀ m ∈ s, m = i ∨ m = j ∨ k ≤ m) :
    triple s = (i, j, k) := by
  have h₁ : sInf s = i :=
    le_antisymm (Nat.sInf_le hi) (le_csInf ⟨i, hi⟩ fun m hm ↦ by have := hs m hm; omega)
  have h₂ : j ∈ s \ {i} := ⟨hj, hij.ne'⟩
  have h₃ : sInf (s \ {i}) = j := by
    apply le_antisymm (Nat.sInf_le h₂) (le_csInf ⟨_, h₂⟩ ?_)
    rintro m ⟨hm, hn⟩
    exact ((hs m hm).resolve_left hn).elim Eq.ge (fun h ↦ hjk.le.trans h)
  have h₄ : k ∈ (s \ {i}) \ {j} := ⟨⟨hk, (hij.trans hjk).ne'⟩, hjk.ne'⟩
  have h₅ : sInf ((s \ {i}) \ {j}) = k := by
    apply le_antisymm (Nat.sInf_le h₄) (le_csInf ⟨_, h₄⟩ ?_)
    rintro m ⟨⟨hm, hn⟩, hl⟩
    exact ((hs m hm).resolve_left hn).resolve_left hl
  simp only [triple, h₁, h₃, h₅]

/-- A single colour on all triples of a positive set, uniformly on a
perfect rectangle, for any family of tests with the Baire property. -/
theorem DiagonalIdeal.baire_triples (h : DiagonalIdeal I) {S : Set ℕ} (hs : S ∉ I)
    [Finite D] [Nonempty D] (g : ℕ → ℕ → ℕ → (Fin d → Path) → D)
    (hg : ∀ i j k e, BaireMeasurableSet {x | g i j k x = e}) :
    ∃ A ⊆ S, A ∉ I ∧ ∃ e : D, ∃ P : Fin d → Set Path, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
      ∀ i ∈ A, ∀ j ∈ A, ∀ k ∈ A, i < j → j < k →
        ∀ x, (∀ l, x l ∈ P l) → g i j k x = e := by
  let G : BranchTest d D := fun _ t ↦
    let z := triple t
    g z.1 z.2.1 z.2.2
  obtain ⟨A, ha, hp, e, P, hP, hsel, _⟩ :=
    h.baire_levels hs G (fun _ _ e ↦ hg _ _ _ e)
  have hi : A.Infinite := fun hf ↦ hp (h.finite _ hf)
  refine ⟨A, ha, hp, e, P, hP, ?_⟩
  intro i hia j hja k hka hij hjk x hx
  let B := insert i (insert j (A \ Iio k))
  have hb : B ⊆ A := insert_subset hia (insert_subset hja sdiff_subset)
  have hbi : B.Infinite := (hi.sdiff (finite_Iio k)).mono
    ((subset_insert _ _).trans (subset_insert _ _))
  obtain ⟨b, ⟨_, hhit⟩, hk⟩ := (hsel.often B hb hbi).exists_gt k
  have ht : triple ↑(cut B b) = (i, j, k) := by
    apply triple_eq hij hjk
    · exact mem_cut.mpr ⟨hij.trans (hjk.trans hk), .inl rfl⟩
    · exact mem_cut.mpr ⟨hjk.trans hk, .inr (.inl rfl)⟩
    · exact mem_cut.mpr ⟨hk, .inr (.inr ⟨hka, lt_irrefl k⟩)⟩
    intro m hm
    exact (mem_cut.mp hm).2.imp_right fun h' ↦ h'.imp_right fun h'' ↦ le_of_not_gt h''.2
  simpa only [G, ht] using hhit x hx

end TopologyByExample.ParameterizedHL
