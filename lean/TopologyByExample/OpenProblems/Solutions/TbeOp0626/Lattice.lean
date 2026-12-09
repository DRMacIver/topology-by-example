/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0626.Poset
public import Mathlib.Topology.Order.ScottTopology
public import Mathlib.Data.Set.Countable

/-!
# The Dedekind–MacNeille completion of `Pt` and its Scott topology

We equip the Dedekind–MacNeille completion `DedekindCut Pt` (a complete lattice whose elements
are determined by their left sets, which are the intersections of principal ideals of `Pt`) with
its Scott topology, and prove:

* `countable`: the completion is countable, since the left set of a cut is the whole of `Pt`, the
  principal ideal of a top, or finite;
* `isIrreducible_A`: the set `A` of cuts other than the top is irreducible;
* `not_closure_singleton_eq_A`: `A` is not the closure of a point.

The irreducibility argument follows Lemma 4.3 of Miao, Xi, Li and Zhao, transported along the
principal embedding.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set DedekindCut

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0626

open Row Pt

/-! ### Cuts -/

lemma mem_left_iff {X : DedekindCut Pt} {x : Pt} : x ∈ X.left ↔ ∀ w ∈ X.right, x ≤ w := by
  rw [← lowerBounds_right]
  rfl

lemma mem_right_principal (x : Pt) : x ∈ (principal x).right := by
  rw [← upperBounds_left, left_principal]
  exact fun _ hy ↦ hy

lemma le_principal_of_mem_right {X : DedekindCut Pt} {w : Pt} (hw : w ∈ X.right) :
    X ≤ principal w := by
  rw [← left_subset_left_iff, left_principal]
  exact fun x hx ↦ mem_left_iff.1 hx w hw

/-- The cuts other than the top: those with a nonempty right set. -/
def A : Set (DedekindCut Pt) := {X | X.right.Nonempty}

lemma principal_mem_A (x : Pt) : principal x ∈ A := ⟨x, mem_right_principal x⟩

/-- If the upper bounds of `D` in `Pt` are exactly `top r`, then the principal cut of `top r` is
the least upper bound of the principal cuts of the members of `D`. -/
lemma isLUB_principal_image {D : Set Pt} {r : Row}
    (hD : ∀ y, y ∈ upperBounds D ↔ y = top r) :
    IsLUB (principal '' D) (principal (top r)) := by
  constructor
  · rintro _ ⟨d, hd, rfl⟩
    exact principal_le_principal.2 ((hD _).2 rfl hd)
  · intro X hX
    rw [principal_le_iff, mem_left_iff]
    intro w hw
    have hub : w ∈ upperBounds D := fun d hd ↦ by
      have := hX ⟨d, hd, rfl⟩
      rw [principal_le_iff, mem_left_iff] at this
      exact this w hw
    rw [(hD w).1 hub]

/-! ### The Scott topology -/

instance : TopologicalSpace (DedekindCut Pt) := Topology.scott _ univ

instance : Topology.IsScott (DedekindCut Pt) univ := ⟨rfl⟩

lemma isOpen_iff' {W : Set (DedekindCut Pt)} : IsOpen W ↔ IsUpperSet W ∧ DirSupInacc W := by
  rw [Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]

lemma exists_principal_mem {W : Set (DedekindCut Pt)} (hW : IsOpen W) {D : Set Pt}
    (hne : D.Nonempty) (hdir : DirectedOn (· ≤ ·) D) {r : Row}
    (hD : ∀ y, y ∈ upperBounds D ↔ y = top r) (hr : principal (top r) ∈ W) :
    ∃ d ∈ D, principal d ∈ W := by
  have hdir' : DirectedOn (· ≤ ·) (principal '' D) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
    exact ⟨_, ⟨c, hc, rfl⟩, principal_le_principal.2 hac, principal_le_principal.2 hbc⟩
  obtain ⟨_, ⟨d, hd, rfl⟩, hdW⟩ :=
    (isOpen_iff'.1 hW).2 (hne.image _) hdir' (isLUB_principal_image hD) hr
  exact ⟨d, hd, hdW⟩

lemma principal_mem_of_le {W : Set (DedekindCut Pt)} (hW : IsOpen W) {x y : Pt} (hxy : x ≤ y)
    (hx : principal x ∈ W) : principal y ∈ W :=
  (isOpen_iff'.1 hW).1 (principal_le_principal.2 hxy) hx

/-- A Scott open set containing the principal cut of `top c` contains that of a chain node of
row `c`. -/
lemma exists_cnode_mem {W : Set (DedekindCut Pt)} (hW : IsOpen W) {c : Row}
    (h : principal (top c) ∈ W) : ∃ a, principal (cnode c a) ∈ W := by
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := exists_principal_mem hW (range_nonempty (cnode c))
    (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
      exact ⟨_, ⟨max a b, rfl⟩, ⟨rfl, le_max_left a b⟩, ⟨rfl, le_max_right a b⟩⟩)
    (r := c)
    (fun y ↦ ⟨fun hy ↦ eq_top_of_unbounded_cnode fun N ↦ ⟨N, le_rfl, hy ⟨N, rfl⟩⟩,
      by rintro rfl _ ⟨k, rfl⟩; exact Or.inl rfl⟩) h
  exact ⟨a, ha⟩

/-! ### The sequence built inside the second open set -/

section Seq

variable (G : List ℕ → Prop) (step : ∀ l, G l → ∃ a, G (a :: l)) (h0 : G [])

/-- The reversed words built by repeatedly applying `step`. -/
noncomputable def vseq : ℕ → {l : List ℕ // G l}
  | 0 => ⟨[], h0⟩
  | k + 1 => ⟨Classical.choose (step _ (vseq k).property) :: (vseq k).val,
      Classical.choose_spec (step _ (vseq k).property)⟩

/-- The letter added at stage `k`. -/
noncomputable def vlet (k : ℕ) : ℕ := Classical.choose (step _ (vseq G step h0 k).property)

lemma vseq_succ (k : ℕ) :
    (vseq G step h0 (k + 1)).val = vlet G step h0 k :: (vseq G step h0 k).val := rfl

lemma length_vseq (k : ℕ) : (vseq G step h0 k).val.length = k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [vseq_succ, List.length_cons, ih]

lemma vseq_suffix {k k' : ℕ} (h : k ≤ k') : (vseq G step h0 k).val <:+ (vseq G step h0 k').val := by
  induction k', h using Nat.le_induction with
  | base => exact List.suffix_refl _
  | succ k' _ ih => rw [vseq_succ]; exact ih.trans (List.suffix_cons _ _)

end Seq

/-- **Irreducibility, core step** (after Miao–Xi–Li–Zhao, Lemma 4.3): two Scott open sets
containing principal cuts of tops contain a common principal cut of a top. -/
lemma exists_common_top {W₁ W₂ : Set (DedekindCut Pt)} (h₁ : IsOpen W₁) (h₂ : IsOpen W₂)
    {n m : Row} (hn : principal (top n) ∈ W₁) (hm : principal (top m) ∈ W₂) :
    ∃ r, principal (top r) ∈ W₁ ∧ principal (top r) ∈ W₂ := by
  let G : List ℕ → Prop := fun l ↦ principal (top (par n m l)) ∈ W₂
  have step : ∀ l, G l → ∃ a, G (a :: l) := fun l hl ↦ by
    obtain ⟨a, ha⟩ := exists_cnode_mem h₂ hl
    exact ⟨a, principal_mem_of_le h₂ (cnode_le_top_gad n m a l) ha⟩
  have h0 : G [] := hm
  let f : ℕ → Pt := fun k ↦ tnode n (vlet G step h0 k) (vseq G step h0 k).val
  have hmono : Monotone f := fun k k' hkk' ↦ by
    refine ⟨rfl, ?_⟩
    rw [← vseq_succ, ← vseq_succ]
    exact vseq_suffix G step h0 (Nat.succ_le_succ hkk')
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := exists_principal_mem h₁ (range_nonempty f)
    (directedOn_range.2 hmono.directed_le) (r := n)
    (fun y ↦ ⟨fun hy ↦ eq_top_of_unbounded_tnode fun N ↦
        ⟨vlet G step h0 N, (vseq G step h0 N).val, (length_vseq G step h0 N).ge, hy ⟨N, rfl⟩⟩,
      by rintro rfl _ ⟨k, rfl⟩; exact Or.inl rfl⟩) hn
  refine ⟨gad n m (vlet G step h0 k) (vseq G step h0 k).val,
    principal_mem_of_le h₁ (tnode_le_top_gad _ _ _ _) hk, ?_⟩
  have := (vseq G step h0 (k + 1)).property
  simp only [G, vseq_succ, par_cons] at this
  exact this

lemma exists_top_mem {W : Set (DedekindCut Pt)} (hW : IsOpen W) {X : DedekindCut Pt}
    (hX : X ∈ A) (hXW : X ∈ W) : ∃ q, principal (top q) ∈ W := by
  obtain ⟨w, hw⟩ := hX
  exact ⟨w.rowOf, principal_mem_of_le hW (le_top_rowOf w)
    ((isOpen_iff'.1 hW).1 (le_principal_of_mem_right hw) hXW)⟩

/-- The set `A` of cuts other than the top is irreducible in the Scott topology. -/
theorem isIrreducible_A : IsIrreducible A := by
  refine ⟨⟨_, principal_mem_A (top base)⟩, ?_⟩
  rintro W₁ W₂ h₁ h₂ ⟨X₁, hX₁A, hX₁W⟩ ⟨X₂, hX₂A, hX₂W⟩
  obtain ⟨n, hn⟩ := exists_top_mem h₁ hX₁A hX₁W
  obtain ⟨m, hm⟩ := exists_top_mem h₂ hX₂A hX₂W
  obtain ⟨r, hr₁, hr₂⟩ := exists_common_top h₁ h₂ hn hm
  exact ⟨_, principal_mem_A _, hr₁, hr₂⟩

/-- `A` is not the closure of a point. -/
theorem not_closure_singleton_eq_A (X : DedekindCut Pt) : closure {X} ≠ A := by
  intro h
  rw [Topology.IsScott.closure_singleton] at h
  have hX : X ∈ A := h ▸ (le_refl X)
  have h₁ : principal (top base) ≤ X := by
    rw [← mem_Iic, h]; exact principal_mem_A _
  have h₂ : principal (top (gad base base 0 [])) ≤ X := by
    rw [← mem_Iic, h]; exact principal_mem_A _
  obtain ⟨w, hw⟩ := hX
  rw [principal_le_iff, mem_left_iff] at h₁ h₂
  have e₁ : w = top base := h₁ w hw
  have e₂ : w = top (gad base base 0 []) := h₂ w hw
  rw [e₁] at e₂
  simp at e₂

/-! ### Countability -/

lemma finite_Iic_cnode (r : Row) (k : ℕ) : (Iic (cnode r k)).Finite := by
  refine ((finite_Iic k).image (cnode r)).subset ?_
  intro z hz
  cases z with
  | top r' => exact absurd (top_le_iff.1 hz) (by simp)
  | cnode q j => obtain ⟨rfl, hj⟩ := hz; exact ⟨j, hj, rfl⟩
  | tnode q b l => exact hz.elim

/-- Tree nodes of row `r` indexed by a list (junk value on the empty list). -/
def tn (r : Row) : List ℕ → Pt
  | [] => top base
  | b :: l => tnode r b l

lemma finite_tn (r : Row) (l : List ℕ) : (tn r '' {s | s ∈ l.tails}).Finite :=
  (List.finite_toSet _).image _

lemma tnode_mem_tn {r : Row} {b : ℕ} {l' l : List ℕ} (h : (b :: l') <:+ l) :
    tnode r b l' ∈ tn r '' {s | s ∈ l.tails} :=
  ⟨b :: l', (List.mem_tails _ _).2 h, rfl⟩

lemma finite_Iic_tnode (r : Row) (a : ℕ) (l : List ℕ) : (Iic (tnode r a l)).Finite := by
  refine (finite_tn r (a :: l)).subset ?_
  intro z hz
  cases z with
  | top r' => exact absurd (top_le_iff.1 hz) (by simp)
  | cnode q j => exact hz.elim
  | tnode q b l' => obtain ⟨rfl, h⟩ := hz; exact tnode_mem_tn h

lemma finite_InF (r : Row) : {z | InF z r}.Finite := by
  cases r with
  | base => exact (finite_empty).subset fun z hz ↦ by cases z <;> exact hz.elim
  | gad n m a l =>
    refine ((finite_tn n (a :: l)).union ((finite_Iic a).image (cnode (par n m l)))).subset ?_
    intro z hz
    cases z with
    | top r' => exact hz.elim
    | cnode q j => obtain ⟨rfl, hj⟩ := hz; exact Or.inr ⟨j, hj, rfl⟩
    | tnode q b l' => obtain ⟨rfl, h⟩ := hz; exact Or.inl (tnode_mem_tn h)

lemma InF_of_le_top_of_le_top {z : Pt} {r₁ r₂ : Row} (hr : r₁ ≠ r₂) (h₁ : z ≤ top r₁)
    (h₂ : z ≤ top r₂) : InF z r₁ ∨ InF z r₂ := by
  cases z with
  | top r =>
    rw [top_le_top] at h₁ h₂
    exact absurd (h₁.symm.trans h₂) hr
  | cnode q k =>
    rcases h₁ with rfl | h₁
    · rcases h₂ with rfl | h₂
      · exact absurd rfl hr
      · exact Or.inr h₂
    · exact Or.inl h₁
  | tnode q a l =>
    rcases h₁ with rfl | h₁
    · rcases h₂ with rfl | h₂
      · exact absurd rfl hr
      · exact Or.inr h₂
    · exact Or.inl h₁

lemma finite_Iic_inter {r₁ r₂ : Row} (hr : r₁ ≠ r₂) :
    (Iic (top r₁) ∩ Iic (top r₂)).Finite :=
  ((finite_InF r₁).union (finite_InF r₂)).subset fun _ hz ↦
    InF_of_le_top_of_le_top hr hz.1 hz.2

lemma finite_Iic_of_not_top {y : Pt} (hy : ∀ r, y ≠ top r) : (Iic y).Finite := by
  cases y with
  | top r => exact absurd rfl (hy r)
  | cnode r k => exact finite_Iic_cnode r k
  | tnode r a l => exact finite_Iic_tnode r a l

/-- The left set of a cut is everything, the principal ideal of a top, or finite. -/
lemma left_cases (X : DedekindCut Pt) :
    X.left = univ ∨ (∃ r, X.left = Iic (top r)) ∨ X.left.Finite := by
  by_cases hR : X.right.Nonempty
  · obtain ⟨w, hw⟩ := hR
    by_cases hnode : ∃ y ∈ X.right, ∀ r, y ≠ top r
    · obtain ⟨y, hy, hy'⟩ := hnode
      exact Or.inr (Or.inr ((finite_Iic_of_not_top hy').subset
        fun x hx ↦ mem_left_iff.1 hx y hy))
    push Not at hnode
    obtain ⟨r₁, rfl⟩ := hnode w hw
    by_cases hall : ∀ y ∈ X.right, y = top r₁
    · refine Or.inr (Or.inl ⟨r₁, ?_⟩)
      ext x
      rw [mem_left_iff, mem_Iic]
      exact ⟨fun h ↦ h _ hw, fun h y hy ↦ (hall y hy).symm ▸ h⟩
    push Not at hall
    obtain ⟨y, hy, hyne⟩ := hall
    obtain ⟨r₂, rfl⟩ := hnode y hy
    have hr : r₁ ≠ r₂ := fun e ↦ hyne (e ▸ rfl)
    exact Or.inr (Or.inr ((finite_Iic_inter hr).subset
      fun x hx ↦ ⟨mem_left_iff.1 hx _ hw, mem_left_iff.1 hx _ hy⟩))
  · refine Or.inl ?_
    rw [not_nonempty_iff_eq_empty] at hR
    rw [← lowerBounds_right, hR, lowerBounds_empty]

/-- The completion of `Pt` is countable. -/
instance countable : Countable (DedekindCut Pt) := by
  have hinj : Function.Injective fun X : DedekindCut Pt ↦ X.left := fun _ _ h ↦ DedekindCut.ext h
  have hfin : {s : Set Pt | s.Finite}.Countable := by
    refine (countable_ofPred_finite_subset (countable_univ (α := Pt))).mono ?_
    intro s hs
    exact ⟨hs, subset_univ s⟩
  have hS : (range fun X : DedekindCut Pt ↦ X.left).Countable := by
    refine (((countable_singleton univ).union (countable_range fun r ↦ Iic (top r))).union
      hfin).mono ?_
    rintro _ ⟨X, rfl⟩
    rcases left_cases X with h | ⟨r, h⟩ | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr ⟨r, h.symm⟩)
    · exact Or.inr h
  have := hS.to_subtype
  exact Function.Injective.countable (f := rangeFactorization fun X : DedekindCut Pt ↦ X.left)
    fun X Y h ↦ hinj (congrArg Subtype.val h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0626
