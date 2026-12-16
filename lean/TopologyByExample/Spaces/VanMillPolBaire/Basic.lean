/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch6CorEb

/-!
# Spaces of countable-ordinal sequences with prescribed supremum

This file sets up the vocabulary for a Baire space whose square is not a Baire space.

* `DOmega`: the countable ordinals with the discrete topology (a copy of
  `TopologyByExample.OmegaOne`, with `DOmega.toOmega` the identity equivalence).
* `seqSup f`: the supremum in `OmegaOne` of a sequence `f : ℕ → DOmega`.
* `SupSpace S`: the subspace of the product `ℕ → DOmega` of the sequences whose supremum lies
  in `S ⊆ OmegaOne`.
* `cyl s`: the cylinder of the sequences that begin with the finite list `s`; `pref g m`: the
  list of the first `m` terms of `g`. Cylinders are open and form a neighbourhood base.
* `extend s α`: the sequence that begins with `s` and is constant `α` afterwards; its supremum
  is `α` when `α` bounds `s`. Hence, when `S` is unbounded, every cylinder meets `SupSpace S`.
* Stationary subsets of `OmegaOne` (in the sense of
  `TopologyByExample.FirstCountableCorsonNonEberlein.IsStationary`) are unbounded. The same fact
  is proved, as a private lemma, in the file defining that notion; it is restated here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.StationaryBaire

/-- The countable ordinals with the discrete topology. -/
def DOmega : Type := OmegaOne

/-- The identity equivalence between `DOmega` and `OmegaOne`. -/
def DOmega.toOmega : DOmega ≃ OmegaOne := Equiv.refl _

instance : TopologicalSpace DOmega := ⊥

instance : DiscreteTopology DOmega := ⟨rfl⟩

instance : Nonempty DOmega := ⟨DOmega.toOmega.symm ⊥⟩

open DOmega

/-- The supremum, in `OmegaOne`, of a sequence of countable ordinals. -/
noncomputable def seqSup (f : ℕ → DOmega) : OmegaOne := ⨆ n, toOmega (f n)

theorem bddAbove_range (f : ℕ → DOmega) : BddAbove (range fun n ↦ toOmega (f n)) :=
  OmegaOne.bddAbove_of_countable (countable_range _)

theorem le_seqSup (f : ℕ → DOmega) (n : ℕ) : toOmega (f n) ≤ seqSup f :=
  le_ciSup (bddAbove_range f) n

theorem seqSup_le {f : ℕ → DOmega} {a : OmegaOne} (h : ∀ n, toOmega (f n) ≤ a) :
    seqSup f ≤ a :=
  ciSup_le h

theorem lt_seqSup_iff {f : ℕ → DOmega} {a : OmegaOne} : a < seqSup f ↔ ∃ n, a < toOmega (f n) :=
  lt_ciSup_iff (bddAbove_range f)

/-- The sequences of countable ordinals whose supremum lies in `S`, as a subspace of the product
of countably many discrete copies of `ω₁`. -/
abbrev SupSpace (S : Set OmegaOne) : Type := {f : ℕ → DOmega // seqSup f ∈ S}

/-- The cylinder of the sequences that begin with the list `s`. -/
def cyl (s : List OmegaOne) : Set (ℕ → DOmega) :=
  {g | ∀ i (h : i < s.length), toOmega (g i) = s[i]}

/-- The list of the first `m` terms of a sequence. -/
def pref (g : ℕ → DOmega) (m : ℕ) : List OmegaOne := List.ofFn fun i : Fin m ↦ toOmega (g i)

@[simp] theorem length_pref (g : ℕ → DOmega) (m : ℕ) : (pref g m).length = m :=
  List.length_ofFn

theorem getElem_pref (g : ℕ → DOmega) (m i : ℕ) (h : i < (pref g m).length) :
    (pref g m)[i] = toOmega (g i) := by
  simp [pref]

theorem isOpen_cyl (s : List OmegaOne) : IsOpen (cyl s) := by
  have : cyl s = ⋂ i : Fin s.length,
      (fun g : ℕ → DOmega ↦ g i) ⁻¹' {toOmega.symm s[(i : ℕ)]} := by
    ext g
    simp only [mem_iInter, mem_preimage, mem_singleton_iff]
    constructor
    · intro h i
      rw [← h i i.isLt]
      simp
    · intro h i hi
      have := h ⟨i, hi⟩
      simp only at this
      simp [this]
  rw [this]
  exact isOpen_iInter_of_finite fun i ↦ (isOpen_discrete _).preimage (continuous_apply _)

theorem mem_cyl_pref (g : ℕ → DOmega) (m : ℕ) : g ∈ cyl (pref g m) := fun i h ↦
  (getElem_pref g m i h).symm

theorem cyl_pref_eq_of_mem {g : ℕ → DOmega} {s : List OmegaOne} (hg : g ∈ cyl s) :
    pref g s.length = s := by
  apply List.ext_getElem (by simp)
  intro i h₁ h₂
  rw [getElem_pref, hg i h₂]

/-- Cylinders are antitone along list prefixes. -/
theorem cyl_subset_of_prefix {s t : List OmegaOne} (hst : s <+: t) : cyl t ⊆ cyl s := by
  intro g hg i hi
  rw [hg i (hi.trans_le hst.length_le), hst.getElem hi]

theorem pref_prefix_pref (g : ℕ → DOmega) {m m' : ℕ} (h : m ≤ m') : pref g m <+: pref g m' := by
  rw [List.prefix_iff_eq_take]
  apply List.ext_getElem (by simp [h])
  intro i h₁ h₂
  simp only [List.getElem_take, getElem_pref]

theorem cyl_pref_mono (g : ℕ → DOmega) {m m' : ℕ} (h : m ≤ m') :
    cyl (pref g m') ⊆ cyl (pref g m) :=
  cyl_subset_of_prefix (pref_prefix_pref g h)

/-- Cylinders around a point form a neighbourhood base. -/
theorem exists_cyl_subset {V : Set (ℕ → DOmega)} (hV : IsOpen V) {g : ℕ → DOmega} (hg : g ∈ V) :
    ∃ m, cyl (pref g m) ⊆ V := by
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hV g hg
  refine ⟨I.sup id + 1, fun h hh ↦ hIu fun i hi ↦ ?_⟩
  have hi' : i < (pref g (I.sup id + 1)).length := by
    rw [length_pref]
    exact Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  have := hh i hi'
  rw [getElem_pref] at this
  have heq : h i = g i := toOmega.injective this
  exact heq ▸ (hu i hi).2

/-- Every list of countable ordinals has an upper bound. -/
theorem exists_forall_le (s : List OmegaOne) : ∃ M : OmegaOne, ∀ x ∈ s, x ≤ M := by
  induction s with
  | nil => exact ⟨⊥, by simp⟩
  | cons a s ih =>
    obtain ⟨M, hM⟩ := ih
    exact ⟨max a M, by
      simp only [List.mem_cons, forall_eq_or_imp]
      exact ⟨le_max_left _ _, fun x hx ↦ (hM x hx).trans (le_max_right _ _)⟩⟩

/-- A subset of `OmegaOne` is unbounded if it has elements above every countable ordinal. -/
def Unbounded (S : Set OmegaOne) : Prop := ∀ M : OmegaOne, ∃ x ∈ S, M < x

theorem Unbounded.exists_gt_list {S : Set OmegaOne} (hS : Unbounded S) (s : List OmegaOne)
    (M : OmegaOne) : ∃ α ∈ S, M < α ∧ ∀ x ∈ s, x < α := by
  obtain ⟨N, hN⟩ := exists_forall_le s
  obtain ⟨α, hα, hlt⟩ := hS (max M N)
  exact ⟨α, hα, (le_max_left _ _).trans_lt hlt,
    fun x hx ↦ (hN x hx).trans_lt ((le_max_right _ _).trans_lt hlt)⟩

open FirstCountableCorsonNonEberlein in
/-- A stationary subset of `OmegaOne` is unbounded. -/
theorem unbounded_of_isStationary {S : Set OmegaOne}
    (hS : FirstCountableCorsonNonEberlein.IsStationary S) : Unbounded S := by
  intro M
  have hC : FirstCountableCorsonNonEberlein.IsClub (Ioi M) := by
    refine ⟨?_, fun ⟨N, hN⟩ ↦ ?_⟩
    · have heq : Ioi M = (Iic M)ᶜ := by ext x; simp
      rw [heq]
      exact (OmegaOne.isOpen_Iic M).isClosed_compl
    · obtain ⟨β, hβ⟩ := exists_gt (max M N)
      exact not_lt_of_ge (hN ((le_max_left M N).trans_lt hβ)) ((le_max_right M N).trans_lt hβ)
  obtain ⟨x, hx1, hx2⟩ := hS _ hC
  exact ⟨x, hx2, hx1⟩

/-- The sequence that begins with `s` and is constant `α` afterwards. -/
def extend (s : List OmegaOne) (α : OmegaOne) : ℕ → DOmega := fun i ↦
  if h : i < s.length then toOmega.symm s[i] else toOmega.symm α

theorem extend_mem_cyl (s : List OmegaOne) (α : OmegaOne) : extend s α ∈ cyl s := by
  intro i h
  simp [extend, h]

theorem extend_length (s : List OmegaOne) (α : OmegaOne) : toOmega (extend s α s.length) = α := by
  simp [extend]

theorem seqSup_extend {s : List OmegaOne} {α : OmegaOne} (h : ∀ x ∈ s, x ≤ α) :
    seqSup (extend s α) = α := by
  refine le_antisymm (seqSup_le fun n ↦ ?_) ?_
  · unfold extend
    split_ifs with hn
    · simpa using h _ (List.getElem_mem hn)
    · simp
  · calc α = toOmega (extend s α s.length) := (extend_length s α).symm
      _ ≤ _ := le_seqSup _ _

/-- If `S` is unbounded, every cylinder meets `SupSpace S`. -/
theorem exists_mem_cyl {S : Set OmegaOne} (hS : Unbounded S) (s : List OmegaOne) :
    ∃ f ∈ cyl s, seqSup f ∈ S := by
  obtain ⟨α, hα, -, hs⟩ := hS.exists_gt_list s ⊥
  exact ⟨extend s α, extend_mem_cyl s α, (seqSup_extend fun x hx ↦ (hs x hx).le).symm ▸ hα⟩

end TopologyByExample.OpenProblems.Solutions.StationaryBaire
