/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Data.W.Cardinal
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.SparseTwin005
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.NumberOfOpenSets.Weight.Bound`

Sparse DAG bundle of 11 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Joins
section _Consolidated_001

/-!
# Small subfamilies with the same supremum

In §2.14 of Saharon Shelah, *Remarks on the numbers of ideals of Boolean algebra
and open sets of a topology*, the chain condition on the
regular open algebra controls how many terms are needed to form its joins.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal

namespace TopologyByExample.ShelahWeight

variable {B : Type} [CompleteBooleanAlgebra B]

/-- An antichain refining a family has a maximal possible union precisely when its
supremum covers that of the family. -/
theorem disjoint_refinement_sup (S : Set B) :
    ∃ D : Set B, D.Pairwise Disjoint ∧ (∀ d ∈ D, d ≠ ⊥ ∧ ∃ x ∈ S, d ≤ x) ∧
      sSup D = sSup S := by
  let P (D : Set B) := D.Pairwise Disjoint ∧ ∀ d ∈ D, d ≠ ⊥ ∧ ∃ x ∈ S, d ≤ x
  have hmax : ∃ D, Maximal P D := by
    apply zorn_subset {D | P D}
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun d hd ↦ subset_sUnion_of_mem hd⟩
    · rintro x ⟨d, hd, hx⟩ y ⟨e, he, hy⟩ hne
      obtain ⟨f, hf, hdf, hef⟩ := hchain.directedOn _ hd _ he
      exact (hc hf).1 (hdf hx) (hef hy) hne
    · rintro x ⟨d, hd, hx⟩
      exact (hc hd).2 x hx
  obtain ⟨D, hD⟩ := hmax
  refine ⟨D, hD.1.1, hD.1.2, le_antisymm (sSup_le ?_) (sSup_le ?_)⟩
  · intro d hd
    obtain ⟨s, hs, hds⟩ := (hD.1.2 _ hd).2
    exact hds.trans (le_sSup hs)
  · intro s hs
    by_contra hn
    let q := s ⊓ (sSup D)ᶜ
    have hq : q ≠ ⊥ := fun h ↦ hn (disjoint_compl_right_iff.mp (disjoint_iff.mpr h))
    have hdq (d) (hd : d ∈ D) : Disjoint q d :=
      (disjoint_compl_right.symm.mono inf_le_right (le_sSup hd))
    have hh : P (insert q D) := by
      refine ⟨?_, ?_⟩
      · rintro a (rfl | ha) b (rfl | hb) hab
        · exact (hab rfl).elim
        · exact hdq _ hb
        · exact (hdq _ ha).symm
        · exact hD.1.1 ha hb hab
      · rintro d (rfl | hd)
        · exact ⟨hq, s, hs, inf_le_left⟩
        · exact hD.1.2 _ hd
    have hmem := hD.2 hh (subset_insert q D) (mem_insert q D)
    exact hq (disjoint_self.mp (hdq q hmem))

/-- If every antichain of nonzero elements has size strictly below κ, every
supremum is witnessed by a subfamily of size strictly below κ. -/
theorem small_subfamily_sup (κ : Cardinal) (hc : ∀ D : Set B, D.Pairwise Disjoint →
    (∀ d ∈ D, d ≠ ⊥) → #D < κ) (S : Set B) :
    ∃ T ⊆ S, #T < κ ∧ sSup T = sSup S := by
  obtain ⟨D, hd, hb, he⟩ := disjoint_refinement_sup S
  choose f hf hdf using fun d : D ↦ (hb _ d.property).2
  have hsub : range f ⊆ S := by rintro _ ⟨d, rfl⟩; exact hf d
  refine ⟨range f, hsub, mk_range_le.trans_lt (hc D hd fun d hm ↦ (hb d hm).1),
    le_antisymm (sSup_le_sSup hsub) ?_⟩
  rw [← he]
  exact sSup_le fun d hm ↦ (hdf ⟨d, hm⟩).trans (le_sSup (mem_range_self _))

end TopologyByExample.ShelahWeight

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Hull
section _Consolidated_002

/-!
# Small complete Boolean subalgebras

Shelah, *Remarks on the numbers of ideals of Boolean algebra and open sets of
a topology*, §2.14. Close a set of generators under complements and joins whose
arities are below the chain condition. Well-founded trees bound the size of
this closure.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Ordinal

namespace TopologyByExample.ShelahWeight

/-- The operation symbols for generators, complementation and joins of arity below κ. -/
abbrev Symbol (G : Type) (κ : Cardinal) := Option (G ⊕ κ.ord.ToType)

/-- The type of inputs required at a node with a given operation symbol. -/
def arity (G : Type) (κ : Cardinal) : Symbol G κ → Type
  | none => Unit
  | some (.inl _) => Empty
  | some (.inr i) => Iio i

variable {B : Type} [CompleteBooleanAlgebra B] {G : Type}

/-- Interpret one operation with inputs already valued in the Boolean algebra. -/
noncomputable def interp (κ : Cardinal) (g : G → B) :
    (Σ s : Symbol G κ, arity G κ s → B) → B
  | ⟨none, v⟩ => (v ())ᶜ
  | ⟨some (.inl j), _⟩ => g j
  | ⟨some (.inr _), v⟩ => iSup v

/-- Evaluate a well-founded expression recursively at its generators. -/
noncomputable def eval (κ : Cardinal) (g : G → B) :=
  WType.elim B (interp κ g)

/-- The complete Boolean subalgebra closure of the generator family, presented
as values of well-founded expressions of varying arities. -/
noncomputable def hull (κ : Cardinal) (g : G → B) : Set B := range (eval κ g)

theorem gen_mem_hull (κ : Cardinal) (g : G → B) (j : G) : g j ∈ hull κ g :=
  ⟨⟨some (.inl j), Empty.elim⟩, rfl⟩

theorem compl_mem_hull {κ : Cardinal} {g : G → B} {x : B} (hx : x ∈ hull κ g) :
    xᶜ ∈ hull κ g := by
  obtain ⟨t, rfl⟩ := hx
  exact ⟨⟨none, fun _ ↦ t⟩, rfl⟩

private theorem arity_repr (κ : Cardinal.{0}) (T : Type) (hT : #T < κ) :
    ∃ i : κ.ord.ToType, Nonempty (Iio i ≃ T) := by
  let i := Ordinal.enum (α := κ.ord.ToType) (· < ·)
    ⟨(#T).ord, by simpa only [type_toType, mem_Iio, ord_lt_ord] using (ord_lt_ord.mpr hT)⟩
  refine ⟨i, Cardinal.eq.mp ?_⟩
  change (Ordinal.typein LT.lt i).card = #T
  simp only [typein_enum, card_ord, i]

theorem iSup_mem_hull {κ : Cardinal} {g : G → B} {T : Type} (hT : #T < κ)
    (v : T → B) (hv : ∀ t, v t ∈ hull κ g) : iSup v ∈ hull κ g := by
  change ∀ t, ∃ w, eval κ g w = v t at hv
  choose w hw using hv
  obtain ⟨i, ⟨e⟩⟩ := arity_repr κ T hT
  refine ⟨⟨some (.inr i), fun j ↦ w (e j)⟩, ?_⟩
  change (⨆ j, eval κ g (w (e j))) = iSup v
  simpa only [hw] using e.iSup_comp (g := fun t ↦ eval κ g (w t))

/-- Under the indicated chain condition the hull is closed under *all* joins. -/
theorem sSup_mem_hull {κ : Cardinal} {g : G → B}
    (hc : ∀ D : Set B, D.Pairwise Disjoint → (∀ d ∈ D, d ≠ ⊥) → #D < κ)
    (S : Set B) (hS : S ⊆ hull κ g) : sSup S ∈ hull κ g := by
  obtain ⟨T, hT, hsmall, hsup⟩ := small_subfamily_sup κ hc S
  rw [← hsup, sSup_eq_iSup']
  exact iSup_mem_hull hsmall Subtype.val fun t ↦ hS (hT t.property)

/-- Cardinal bound for the hull of an arbitrary generator family. -/
theorem mk_hull_le (κ θ : Cardinal) (hθ : ℵ₀ ≤ θ) (hκ : ℵ₀ ≤ κ) (hκθ : κ ≤ θ)
    (hp : ∀ d < κ, θ ^ d ≤ θ) (g : G → B) (hg : #G ≤ θ) : #(hull κ g) ≤ θ := by
  apply Cardinal.mk_range_le.trans
  apply WType.cardinalMk_le_of_le
  apply (Cardinal.sum_le_mk_mul_iSup _).trans
  apply Cardinal.mul_le_of_le hθ
  · change #(Option (G ⊕ κ.ord.ToType)) ≤ θ
    simp only [mk_option, mk_sum, Cardinal.lift_id, mk_ord_toType]
    exact add_le_of_le hθ (add_le_of_le hθ hg hκθ) (one_lt_aleph0.le.trans hθ)
  · apply ciSup_le'
    intro s
    apply hp
    rcases s with _ | (j | i)
    · change #Unit < κ
      simpa only [mk_fintype, Fintype.card_unique, Nat.cast_one] using one_lt_aleph0.trans_le hκ
    · change #Empty < κ
      simpa only [mk_eq_zero] using aleph0_pos.trans_le hκ
    · change #(Iio i) < κ
      simpa using Cardinal.mk_Iio_lt i (by simp)

/-- Induction on the expression defining a member of the generated hull. -/
theorem hull_induct {κ : Cardinal} {g : G → B} {A : Set B}
    (hg : ∀ i, g i ∈ A) (hn : ∀ b ∈ A, bᶜ ∈ A)
    (hs : ∀ (T : Type), #T < κ → ∀ f : T → B, (∀ t, f t ∈ A) → iSup f ∈ A) :
    hull κ g ⊆ A := by
  rintro _ ⟨t, rfl⟩
  induction t with
  | mk s v ih =>
    rcases s with _ | (i | i)
    · exact hn _ (ih ())
    · exact hg i
    · exact hs (Iio i) (by simpa using Cardinal.mk_Iio_lt i (by simp)) _ ih

/-- The hull also contains arbitrary infima of its members. -/
theorem sInf_mem_hull {κ : Cardinal} {g : G → B}
    (hc : ∀ D : Set B, D.Pairwise Disjoint → (∀ d ∈ D, d ≠ ⊥) → #D < κ)
    (S : Set B) (hS : S ⊆ hull κ g) : sInf S ∈ hull κ g := by
  have h : (sInf S)ᶜ ∈ hull κ g := by
    rw [compl_sInf']
    exact sSup_mem_hull hc _ (by rintro _ ⟨b, hb, rfl⟩; exact compl_mem_hull (hS hb))
  simpa only [compl_compl] using compl_mem_hull h

end TopologyByExample.ShelahWeight

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Independent
section _Consolidated_003

/-!
# Independent pairs of regular opens and discrete sets

These are the Boolean-algebra induction and compactness steps from §2.14 of
Saharon Shelah, *Remarks on the numbers of ideals of Boolean algebra and open
sets of a topology*. They also work for relatively compact neighborhoods.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section
open Set
namespace TopologyByExample.ShelahWeight

variable {I B : Type*} [LinearOrder I] [BooleanAlgebra B]

/-- Hypotheses available after pressing down the upper and lower projections
in Shelah's chain. They involve only finite algebra operations. -/
structure Projected (C : I → Set B) (u v : I → B) (a b : B) : Prop where
  /-- The two constant projections leave a nonzero interval. -/
  gap : ¬ a ≤ b
  /-- The upper projection belongs to every selected stage. -/
  mem_hi : ∀ i, a ∈ C i
  /-- The lower projection belongs to every selected stage. -/
  mem_lo : ∀ i, b ∈ C i
  /-- Each stage is closed under binary meets. -/
  inf_mem : ∀ i {x y}, x ∈ C i → y ∈ C i → x ⊓ y ∈ C i
  /-- Each stage is closed under complementation. -/
  compl_mem : ∀ i {x}, x ∈ C i → xᶜ ∈ C i
  /-- Earlier inner opens belong to every later stage. -/
  old_u : ∀ i j, i < j → u i ∈ C j
  /-- Earlier outer opens belong to every later stage. -/
  old_v : ∀ i j, i < j → v i ∈ C j
  /-- The constant upper projection is the least old upper bound on the inner open. -/
  upper : ∀ i {x}, x ∈ C i → u i ≤ x → a ≤ x
  /-- The constant lower projection is the greatest old lower bound on the outer open. -/
  lower : ∀ i {x}, x ∈ C i → x ≤ v i → x ≤ b

/-- Arbitrary finite positive and negative specifications have nonzero Boolean meet. -/
theorem finite_patterns {C : I → Set B} {u v : I → B} {a b : B} (h : Projected C u v a b)
    (w : I → Bool) (s : Finset I) :
    ∃ z : B, z ≠ ⊥ ∧ z ≤ a ∧ z ≤ bᶜ ∧
      (∀ i ∈ s, z ≤ if w i then u i else (v i)ᶜ) ∧
      ∀ j, (∀ i ∈ s, i < j) → z ∈ C j := by
  classical
  induction s using Finset.induction_on_max with
  | empty =>
    refine ⟨a ⊓ bᶜ, ?_, inf_le_left, inf_le_right, by simp, fun j _ ↦ ?_⟩
    · intro h0
      exact h.gap (by simpa using (le_compl_iff_disjoint_right.mpr
        (disjoint_iff.mpr h0) : a ≤ bᶜᶜ))
    · exact h.inf_mem j (h.mem_hi j) (h.compl_mem j (h.mem_lo j))
  | insert i s hlt ih =>
    obtain ⟨z, hz, hza, hzb, hs, hmem⟩ := ih
    have hzi := hmem i hlt
    let q := if w i then u i else (v i)ᶜ
    have hq : z ⊓ q ≠ ⊥ := by
      intro h0
      cases hi : w i with
      | false =>
        have hzv : z ≤ v i := by
          simpa only [hi, Bool.false_eq_true, ↓reduceIte, compl_compl,
              q] using (le_compl_iff_disjoint_right.mpr (disjoint_iff.mpr h0) : z ≤ qᶜ)
        exact hz (le_bot_iff.mp ((le_inf (h.lower i hzi hzv) hzb).trans_eq inf_compl_eq_bot))
      | true =>
        have huz : u i ≤ zᶜ := by
          simpa only [hi, ↓reduceIte,
              q] using (le_compl_iff_disjoint_left.mpr (disjoint_iff.mpr h0) : q ≤ zᶜ)
        have hzz := hza.trans (h.upper i (h.compl_mem i hzi) huz)
        exact hz (by simpa only using (disjoint_self.mp (le_compl_iff_disjoint_right.mp hzz)))
    refine ⟨z ⊓ q, hq, inf_le_left.trans hza, inf_le_left.trans hzb, ?_, ?_⟩
    · intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact inf_le_right
      · exact inf_le_left.trans (hs _ hj)
    · intro j hj
      refine h.inf_mem j (hmem j fun m hm ↦ hj _ (Finset.mem_insert_of_mem hm)) ?_
      have hij := hj i (Finset.mem_insert_self _ _)
      cases hi : w i with
      | false => simpa only [hi, Bool.false_eq_true, ↓reduceIte,
          q] using h.compl_mem j (h.old_v i j hij)
      | true => simpa only [hi, ↓reduceIte, q] using h.old_u i j hij

variable {X : Type*} [TopologicalSpace X]

/-- Finite realizability of all single-positive patterns produces a relatively discrete
family once each inner open has compact closure inside its outer open. -/
theorem discrete_of_patterns {u v : I → Set X} (hv : ∀ i, IsOpen (v i))
    (hK : ∀ i, IsCompact (closure (u i))) (huv : ∀ i, closure (u i) ⊆ v i)
    (hp : ∀ i (s : Finset I), ∃ x ∈ u i, ∀ j ∈ s, j ≠ i → x ∉ v j) :
    ∃ f : I → X, Function.Injective f ∧ IsDiscrete (range f) := by
  classical
  have one (i : I) : ∃ x ∈ v i, ∀ j, j ≠ i → x ∉ v j := by
    let T (j : I) := if j = i then univ else (v j)ᶜ
    obtain ⟨x, hx, h⟩ := (hK i).inter_iInter_nonempty T
      (fun j ↦ by by_cases hj : j = i <;> simp [T, hj, (hv j).isClosed_compl]) (fun s ↦ by
        obtain ⟨x, hx, h⟩ := hp i s
        refine ⟨x, subset_closure hx, mem_iInter₂.mpr fun j hj ↦ ?_⟩
        by_cases hji : j = i
        · simp only [hji, ↓reduceIte, mem_univ, T]
        · simpa only [hji, ↓reduceIte, mem_compl_iff, T] using h j hj hji)
    exact ⟨x, huv i hx, fun j hj ↦ by simpa [T, hj] using mem_iInter.mp h j⟩
  choose f hf he using one
  refine ⟨f, fun i j hij ↦ by
    by_contra hne
    exact he i j (Ne.symm hne) (hij ▸ hf j), ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨i, rfl⟩
  refine ⟨v i, hv i, subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hf i, ⟨i, rfl⟩⟩)⟩
  rintro _ ⟨hx, j, rfl⟩
  by_cases hji : j = i
  · simp only [hji, mem_singleton_iff]
  · exact (he j i (Ne.symm hji) hx).elim

/-- The algebraic configurations of §2.14 give discrete subspaces of the original space. -/
theorem discrete_of_projected {C : I → Set (RegOpen X)} {u v : I → RegOpen X}
    {a b : RegOpen X} (h : Projected C u v a b)
    (hK : ∀ i, IsCompact (closure (u i).val)) (huv : ∀ i, closure (u i).val ⊆ (v i).val) :
    ∃ f : I → X, Function.Injective f ∧ IsDiscrete (range f) := by
  classical
  apply discrete_of_patterns (u := fun i ↦ (u i).val) (v := fun i ↦ (v i).val)
    (fun i ↦ (v i).isOpen) hK huv
  intro i s
  obtain ⟨z, hz, _, _, hloc, _⟩ := finite_patterns h (fun j ↦ decide (j = i)) (insert i s)
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp (RegOpen.eq_bot_iff'.not.mp hz)
  refine ⟨x, (show z ≤ u i by simpa using hloc i (Finset.mem_insert_self _ _)) hx, ?_⟩
  intro j hj hji
  have hzj : z ≤ (v j)ᶜ := by simpa [hji] using hloc j (Finset.mem_insert_of_mem hj)
  exact interior_subset (hzj hx)

end TopologyByExample.ShelahWeight

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Projection
section _Consolidated_004

/-!
# The upper and lower projections of a local pair of neighborhoods

At each stage of Shelah's §2.14, too few old regular opens are available to
form a basis. A nested pair at a point therefore leaves a gap between its
two projections to the old complete algebra.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal TopologicalSpace
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

variable {B : Type*} [CompleteLattice B]

/-- Least old upper bound for an element of a complete subalgebra. -/
noncomputable def upper (A : Set B) (u : B) := sInf {x | x ∈ A ∧ u ≤ x}

/-- Greatest old lower bound for an element of a complete subalgebra. -/
noncomputable def lower (A : Set B) (v : B) := sSup {x | x ∈ A ∧ x ≤ v}

theorem le_upper (A : Set B) (u : B) : u ≤ upper A u :=
  le_sInf fun _ h ↦ h.2

theorem lower_le (A : Set B) (v : B) : lower A v ≤ v :=
  sSup_le fun _ h ↦ h.2

theorem upper_le_of_mem {A : Set B} {u x : B} (hx : x ∈ A) (hu : u ≤ x) :
    upper A u ≤ x := sInf_le ⟨hx, hu⟩

theorem le_lower_of_mem {A : Set B} {v x : B} (hx : x ∈ A) (hv : x ≤ v) :
    x ≤ lower A v := le_sSup ⟨hx, hv⟩

variable {X : Type} [TopologicalSpace X] [LocallyCompactSpace X] [RegularSpace X]

private theorem compact_regular_between {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : RegOpen X, x ∈ V.val ∧ closure V.val ⊆ U ∧ IsCompact (closure V.val) := by
  obtain ⟨O, hO, hxo, hcl, hK⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton ho (singleton_subset_iff.mpr hx)
  have hcl' : closure (RegOpen.reg O).val ⊆ closure O :=
    isClosed_closure.closure_subset_iff.mpr interior_subset
  exact ⟨RegOpen.reg O, RegOpen.subset_reg hO (singleton_subset_iff.mp hxo),
    hcl'.trans hcl, hK.of_isClosed_subset isClosed_closure hcl'⟩

/-- At every stage too small to be a base, there are two nested regular opens
whose projections leave a gap. The inner regular open has compact closure. -/
theorem exists_projection_gap (A : Set (RegOpen X)) (hsmall : max ℵ₀ #A < weight X)
    (hjoin : ∀ S ⊆ A, sSup S ∈ A) :
    ∃ u v : RegOpen X, IsCompact (closure u.val) ∧ closure u.val ⊆ v.val ∧
      ¬ upper A u ≤ lower A v := by
  classical
  by_contra! hn
  let basis := (fun V : RegOpen X ↦ V.val) '' A
  apply hsmall.not_ge
  apply (weight_le_of_isTopologicalBasis (B := basis) ?_).trans
  · exact max_le_max_left _ Cardinal.mk_image_le
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨v, _, rfl⟩
      exact v.isOpen
    · intro x O hx hO
      obtain ⟨v, hxv, hvO, _⟩ := compact_regular_between hO hx
      obtain ⟨u, hxu, huv, hK⟩ := compact_regular_between v.isOpen hxv
      have hmem : lower A v ∈ A := hjoin _ fun _ h ↦ h.1
      refine ⟨(lower A v).val, ⟨_, hmem, rfl⟩, ?_, ?_⟩
      · exact (hn u v hK huv) (le_upper A u hxu)
      · exact fun _ hx ↦ hvO (subset_closure ((lower_le A v) hx))

end TopologyByExample.ShelahWeight

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Stages
section _Consolidated_005

/-!
# Recursion for Shelah's pairs of regular opens

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

variable {B I : Type} [CompleteBooleanAlgebra B] [LinearOrder I]

/-- All coordinates of a family of pairs. -/
def coords {T : Type} (p : T → B × B) (i : T × Bool) := if i.2 then (p i.1).1 else (p i.1).2

/-- At index i the old algebra is generated by both entries of all earlier pairs. -/
noncomputable def past (κ : Cardinal) (p : I → B × B) (i : I) : Set B :=
  hull κ (coords (fun j : Iio i ↦ p j))

theorem first_mem_past (κ : Cardinal) (p : I → B × B) {i j : I} (h : i < j) :
    (p i).1 ∈ past κ p j := by
  exact gen_mem_hull κ (coords (fun k : Iio j ↦ p k)) (⟨i, h⟩, true)

theorem second_mem_past (κ : Cardinal) (p : I → B × B) {i j : I} (h : i < j) :
    (p i).2 ∈ past κ p j := by
  exact gen_mem_hull κ (coords (fun k : Iio j ↦ p k)) (⟨i, h⟩, false)

theorem past_mono (κ : Cardinal) (p : I → B × B) : Monotone (past κ p) := by
  intro i j hij
  apply hull_induct
  · rintro ⟨x, b⟩
    cases b
    · exact second_mem_past _ _ (x.property.trans_le hij)
    · exact first_mem_past _ _ (x.property.trans_le hij)
  · exact fun _ ↦ compl_mem_hull
  · exact fun _ ht ↦ iSup_mem_hull ht

/-- At a stage of cofinality at least κ, all old elements already appeared
before that stage. No equality of the cofinality to κ is needed. -/
theorem earlier_of_mem_past (κ : Cardinal) (hκ : ℵ₀ ≤ κ) (p : I → B × B) {i : I}
    (hi : κ ≤ Order.cof (Iio i)) {b : B} (hb : b ∈ past κ p i) :
    ∃ j < i, b ∈ past κ p j := by
  let A : Set B := {b | ∃ j < i, b ∈ past κ p j}
  have bound {T : Type} (ht : #T < κ) (f : T → Iio i) :
      ∃ j : Iio i, ∀ t, f t < j := by
    have hn : ¬ IsCofinal (range f) := fun h ↦
      (ht.trans_le hi).not_ge ((Order.cof_le h).trans mk_range_le)
    obtain ⟨j, hj⟩ := not_isCofinal_iff.mp hn
    exact ⟨j, fun t ↦ hj _ (mem_range_self t)⟩
  apply hull_induct (A := A) (g := coords (fun j : Iio i ↦ p j)) (κ := κ) ?_ ?_ ?_ hb
  · rintro ⟨x, b⟩
    obtain ⟨j, hj⟩ := bound (T := Unit) (by simpa using one_lt_aleph0.trans_le hκ) (fun _ ↦ x)
    refine ⟨j, j.property, ?_⟩
    cases b
    · exact second_mem_past _ _ (hj ())
    · exact first_mem_past _ _ (hj ())
  · rintro x ⟨j, hj, hx⟩
    exact ⟨j, hj, compl_mem_hull hx⟩
  · intro T ht f hf
    change ∀ t, ∃ j < i, f t ∈ past κ p j at hf
    choose j hj hm using hf
    obtain ⟨k, hk⟩ := bound ht fun t ↦ ⟨j t, hj t⟩
    exact ⟨k, k.property, iSup_mem_hull ht f fun t ↦ past_mono κ p (hk t).le (hm t)⟩

variable {X : Type} [TopologicalSpace X] [LocallyCompactSpace X] [RegularSpace X]

/-- Recursively choose a pair of relatively compactly nested regular opens with
a projection gap against the complete algebra generated at each earlier stage. -/
theorem exists_pairs [WellFoundedLT I] (κ : Cardinal) (hκ : ℵ₀ ≤ κ)
    (hc : ∀ D : Set (RegOpen X), D.Pairwise Disjoint → (∀ d ∈ D, d ≠ ⊥) → #D < κ)
    (hsmall : ∀ i : I, ∃ θ : Cardinal, κ ≤ θ ∧ #(Iio i) ≤ θ ∧
      (∀ d < κ, θ ^ d ≤ θ) ∧ θ < weight X) :
    ∃ p : I → RegOpen X × RegOpen X, ∀ i,
      IsCompact (closure (p i).1.val) ∧ closure (p i).1.val ⊆ (p i).2.val ∧
      ¬ upper (past κ p i) (p i).1 ≤ lower (past κ p i) (p i).2 := by
  classical
  let P (A : Set (RegOpen X)) (z : RegOpen X × RegOpen X) :=
    IsCompact (closure z.1.val) ∧ closure z.1.val ⊆ z.2.val ∧ ¬ upper A z.1 ≤ lower A z.2
  have step (i : I) (g : Iio i → RegOpen X × RegOpen X) : ∃ z, P (hull κ (coords g)) z := by
    obtain ⟨θ, hκθ, hiθ, hp, hθ⟩ := hsmall i
    have hω := hκ.trans hκθ
    have hsize : #(Iio i × Bool) ≤ θ := by
      simp only [mk_prod, Cardinal.lift_id, mk_fintype, Fintype.card_bool]
      exact Cardinal.mul_le_of_le hω hiθ ((natCast_lt_aleph0 (n := 2)).le.trans hω)
    obtain ⟨u, v, hh⟩ := exists_projection_gap (hull κ (coords g))
      ((max_le hω (mk_hull_le κ θ hω hκ hκθ hp _ hsize)).trans_lt hθ)
      (sSup_mem_hull hc)
    exact ⟨(u,v), hh⟩
  let pick (i : I) (g : ∀ j, j < i → RegOpen X × RegOpen X) :=
    (step i fun j ↦ g j j.property).choose
  let p := wellFounded_lt.fix pick
  refine ⟨p, fun i ↦ ?_⟩
  change P (past κ p i) (p i)
  have eqn : p i = pick i (fun j _ ↦ p j) := WellFounded.fix_eq ..
  conv_rhs => rw [eqn]
  exact (step i fun j ↦ p j).choose_spec

end TopologyByExample.ShelahWeight

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Stationary
section _Consolidated_006

/-!
# Pressing down the projections

The proof of stationarity generalizes the argument for ω₁ below ω₂ in
`TopologyByExample.Theorems.DowkerAlephTwo.Ordinals.isStationary_E`.
It uses Mathlib's club enumeration and pressing-down theorem.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

open Ordinal in
/-- Below a regular μ, points of any prescribed infinite regular cofinality κ < μ
form a stationary set. -/
theorem stationary_cof (μ κ : Cardinal.{0}) (hμ : μ.IsRegular) (hκ : κ.IsRegular) (hlt : κ < μ) :
    IsStationary {i : μ.ord.ToType | Order.cof (Iio i) = κ} := by
  classical
  let I := μ.ord.ToType
  have hco : Order.cof I = μ := (Ordinal.cof_toType _).trans hμ.cof_ord
  let : IsRegularCardinalOrder I := ⟨by rw [hco, Ordinal.type_toType]⟩
  intro C hC
  let x : I := Ordinal.enum (α := I) (· < ·) ⟨κ.ord, by simpa [I] using ord_strictMono hlt⟩
  have hx : Order.cof (Iio x) = κ := by
    rw [Order.cof_Iio, Ordinal.typein_enum, hκ.cof_ord]
  let f := Subtype.val ∘ Order.enum C hC.isCofinal
  have hf := hC.isNormal_enum
  have hn : Nonempty (Iio x) := Order.cof_ne_zero_iff.mp (hx ▸ hκ.ne_zero)
  have hsup : IsLUB (Iio x) x := by
    refine ⟨fun a ha ↦ ha.le, fun a ha ↦ le_of_not_gt fun hax ↦ ?_⟩
    have ht : IsTop (⟨a, hax⟩ : Iio x) := fun z ↦ ha z.property
    have hc := Order.cof_eq_one_iff.mpr ⟨_, ht⟩
    exact (one_lt_aleph0.trans_le hκ.aleph0_le).ne' (hx.symm.trans hc)
  let g : Iio x → Iio (f x) := fun z ↦ ⟨f z, hf.strictMono z.property⟩
  have hg : StrictMono g := fun _ _ h ↦ hf.strictMono h
  have hcf : IsCofinal (range g) := by
    intro z
    obtain ⟨_, ⟨a, ha, rfl⟩, hz, _⟩ :=
      (hf.leftOrdContinuous (Set.nonempty_coe_sort.mp hn) hsup).exists_between z.property
    exact ⟨g ⟨a, ha⟩, mem_range_self _, hz.le⟩
  exact ⟨f x, (Order.cof_congr_of_strictMono hg hcf).symm.trans hx,
    (Order.enum C hC.isCofinal x).property⟩

/-- A value appearing strictly earlier in a chain whose stages are all small
is constant on a stationary subset of its stationary domain. -/
theorem stationary_constant_of_earlier {I B : Type} [LinearOrder I] [WellFoundedLT I]
    [IsRegularCardinalOrder I] {S : Set I} (hs : IsStationary S) (hco : Order.cof I ≠ ℵ₀)
    (C : I → Set B) (hc : ∀ i, #(C i) < Order.cof I) (f : I → B)
    (he : ∀ i ∈ S, ∃ j < i, f i ∈ C j) :
    ∃ b : B, IsStationary (S ∩ f ⁻¹' {b}) := by
  classical
  let r i := if hi : i ∈ S then (he i hi).choose else i
  have hr : ∀ i ∈ S, r i < i := fun i hi ↦ by
    simpa only [hi, ↓reduceDIte, r] using (he i hi).choose_spec.1
  obtain ⟨j, hj⟩ := exists_isStationary_preimage_singleton hco hs hr
  let F (b : C j) := S ∩ f ⁻¹' {b.val}
  have hU : IsStationary (⋃ b, F b) := hj.mono (by
    rintro i ⟨hi, hij⟩
    have hij' : r i = j := hij
    have hm : f i ∈ C j := by simpa only [← hij', hi, ↓reduceDIte, r] using (he i hi).choose_spec.2
    exact mem_iUnion.mpr ⟨⟨f i, hm⟩, hi, rfl⟩)
  obtain ⟨b, hb⟩ := (isStationary_iUnion_iff hco (by simpa using hc j)).mp hU
  exact ⟨b.val, hb⟩

end TopologyByExample.ShelahWeight

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Regular
section _Consolidated_007

/-! # The regular-cardinal case of Shelah's weight and spread argument

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

variable {X : Type} [TopologicalSpace X] [LocallyCompactSpace X] [RegularSpace X]

/-- If μ is regular, μ ≤ w(X), and taking powers of exponent below the
regular chain-condition cardinal κ leaves cofinally many bounds below μ
unchanged, X has a discrete subspace of size at least μ. -/
theorem exists_discrete_of_regular (μ κ : Cardinal) (hμ : μ.IsRegular) (hκ : κ.IsRegular)
    (hlt : κ < μ) (hw : μ ≤ weight X)
    (hc : ∀ D : Set (RegOpen X), D.Pairwise Disjoint → (∀ d ∈ D, d ≠ ⊥) → #D < κ)
    (hpow : ∀ θ₀ < μ, ∃ θ < μ, κ ≤ θ ∧ θ₀ ≤ θ ∧ ∀ d < κ, θ ^ d ≤ θ) :
    ∃ D : Set X, IsDiscrete D ∧ μ ≤ #D := by
  classical
  let I := μ.ord.ToType
  have hco : Order.cof I = μ := (Ordinal.cof_toType _).trans hμ.cof_ord
  let : IsRegularCardinalOrder I := ⟨by rw [hco, Ordinal.type_toType]⟩
  have hs (i : I) := hpow (#(Iio i)) (by simpa [I] using mk_Iio_lt i (by simp [I]))
  obtain ⟨p, hp⟩ := exists_pairs (X := X) (I := I) κ hκ.aleph0_le hc (fun i ↦ by
    obtain ⟨θ, hθ, hκθ, hiθ, hclosed⟩ := hs i
    exact ⟨θ, hκθ, hiθ, hclosed, hθ.trans_le hw⟩)
  let C := past κ p
  let a (i : I) := upper (C i) (p i).1
  let b (i : I) := lower (C i) (p i).2
  have hcard (i : I) : #(C i) < Order.cof I := by
    obtain ⟨θ, hθ, hκθ, hiθ, hclosed⟩ := hs i
    rw [hco]
    apply lt_of_le_of_lt _ hθ
    apply mk_hull_le κ θ (hκ.aleph0_le.trans hκθ) hκ.aleph0_le hκθ hclosed
    simp only [mk_prod, Cardinal.lift_id, mk_fintype, Fintype.card_bool]
    exact Cardinal.mul_le_of_le (hκ.aleph0_le.trans hκθ) hiθ
      ((natCast_lt_aleph0 (n := 2)).le.trans (hκ.aleph0_le.trans hκθ))
  have ha (i : I) : a i ∈ C i := sInf_mem_hull hc _ fun _ h ↦ h.1
  have hb (i : I) : b i ∈ C i := sSup_mem_hull hc _ fun _ h ↦ h.1
  let E : Set I := {i | Order.cof (Iio i) = κ}
  have hE : IsStationary E := stationary_cof μ κ hμ hκ hlt
  have hω : Order.cof I ≠ ℵ₀ := by rw [hco]; exact (hκ.aleph0_le.trans_lt hlt).ne'
  obtain ⟨A, hA⟩ := stationary_constant_of_earlier hE hω C hcard a fun i hi ↦
    earlier_of_mem_past κ hκ.aleph0_le p (ge_of_eq hi) (ha i)
  obtain ⟨B, hB⟩ := stationary_constant_of_earlier hA hω C hcard b fun i hi ↦
    earlier_of_mem_past κ hκ.aleph0_le p (ge_of_eq hi.1) (hb i)
  let S := (E ∩ a ⁻¹' {A}) ∩ b ⁻¹' {B}
  have hS : IsStationary S := hB
  have hA' (i : S) : a i = A := i.property.1.2
  have hB' (i : S) : b i = B := i.property.2
  have hP : Projected (fun i : S ↦ C i) (fun i ↦ (p i).1) (fun i ↦ (p i).2) A B := by
    obtain ⟨i, hi⟩ := hS.nonempty
    let i₀ : S := ⟨i, hi⟩
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [← hA' i₀, ← hB' i₀]
      exact (hp i).2.2
    · exact fun i ↦ hA' i ▸ ha i
    · exact fun i ↦ hB' i ▸ hb i
    · intro i x y hx hy
      rw [← sInf_pair]
      exact sInf_mem_hull hc _ (pair_subset hx hy)
    · exact fun _ ↦ compl_mem_hull
    · exact fun _ _ ↦ first_mem_past κ p
    · exact fun _ _ ↦ second_mem_past κ p
    · intro i x hx hx'
      rw [← hA' i]
      exact upper_le_of_mem hx hx'
    · intro i x hx hx'
      rw [← hB' i]
      exact le_lower_of_mem hx hx'
  obtain ⟨f, hf, hd⟩ := discrete_of_projected hP (fun i ↦ (hp i).1) fun i ↦ (hp i).2.1
  exact ⟨range f, hd, hco ▸ (Order.cof_le hS.isCofinal).trans (by
    simpa only [lift_eq_id, id_eq] using (Cardinal.mk_range_eq_of_injective hf).ge)⟩

end TopologyByExample.ShelahWeight

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Powers
section _Consolidated_008

/-! # Binary strings of length below a regular cardinal

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order

namespace TopologyByExample.ShelahWeight

/-- Cantor's theorem implies κ ≤ 2^{<κ} for every cardinal κ. -/
theorem le_two_powerlt (κ : Cardinal) : κ ≤ 2 ^< κ := by
  by_contra! h
  exact ((Cardinal.cantor (2 ^< κ)).trans_le (le_powerlt 2 h)).false

/-- A function indexed by fewer than κ elements into the union of the binary
power sets of smaller ordinals only uses boundedly many lengths. -/
theorem powerlt_closed_of_regular {κ : Cardinal.{0}} (hκ : κ.IsRegular) (hω : ℵ₀ < κ) :
    ∀ d < κ, ((2 : Cardinal) ^< κ) ^ d ≤ 2 ^< κ := by
  classical
  intro d hd
  let I := κ.ord.ToType
  let F (i : I) := Set (Iio i)
  let A := Σ i, F i
  let H := (2 : Cardinal) ^< κ
  have hco : Order.cof I = κ := (Ordinal.cof_toType _).trans hκ.cof_ord
  have hcard (i : I) : #(Iio i) < κ := by simpa [I] using mk_Iio_lt i (by simp [I])
  have hHA : H ≤ #A := by
    apply powerlt_le.mpr
    intro e he
    let i : I := Ordinal.enum (α := I) (· < ·) ⟨e.ord, by simpa [I] using ord_lt_ord.mpr he⟩
    have hi : #(Iio i) = e := by
      change (Ordinal.typein LT.lt i).card = e
      simp only [Ordinal.typein_enum, card_ord, i]
    rw [← hi, ← Cardinal.mk_set]
    exact Cardinal.mk_le_of_injective
      (show Function.Injective (Sigma.mk i : F i → A) from sigma_mk_injective)
  have hωH := hω.le.trans (le_two_powerlt κ)
  let Q (i : I) := Σ j : Iio i, F j.val
  have hQ (i : I) : #(d.out → Q i) ≤ H := by
    let t := max ℵ₀ (#(Iio i))
    have hti : t < κ := max_lt hω (hcard i)
    have hQt : #(Q i) ≤ 2 ^ t := by
      rw [show #(Q i) = Cardinal.sum (fun j : Iio i ↦ #(F j.val)) from mk_sigma _]
      apply (sum_le_mk_mul_iSup _).trans
      apply Cardinal.mul_le_of_le ((le_max_left _ _).trans (Cardinal.cantor t).le)
        ((le_max_right _ _).trans (Cardinal.cantor t).le)
      apply ciSup_le'
      intro j
      rw [show #(F j.val) = 2 ^ #(Iio j.val) from mk_set]
      exact power_le_power_left two_ne_zero ((Cardinal.mk_le_mk_of_subset
        (Iio_subset_Iio j.property.le)).trans (le_max_right _ _))
    simp only [mk_arrow, lift_id, mk_out]
    apply (power_le_power_right hQt).trans
    rw [← power_mul]
    apply le_powerlt
    apply (mul_le_of_le (show ℵ₀ ≤ max t d from (le_max_left _ _).trans (le_max_left _ _))
      (le_max_left _ _) (le_max_right _ _)).trans_lt
    exact max_lt hti hd
  have bounded (f : d.out → A) : ∃ i : I, ∀ t, (f t).1 < i := by
    let g : d.out → I := fun t ↦ (f t).1
    have hn : ¬ IsCofinal (range g) := fun h ↦ hd.not_ge (hco ▸
      (Order.cof_le h).trans (by simpa only [mk_out] using (Cardinal.mk_range_le (f := g))))
    obtain ⟨i, hi⟩ := not_isCofinal_iff.mp hn
    exact ⟨i, fun t ↦ hi _ (mem_range_self _)⟩
  choose b hb using bounded
  let code (f : d.out → A) : Σ i : I, d.out → Q i :=
    ⟨b f, fun t ↦ ⟨⟨(f t).1, hb f t⟩, (f t).2⟩⟩
  let decode (y : Σ i : I, d.out → Q i) (t : d.out) : A := ⟨(y.2 t).1.val, (y.2 t).2⟩
  have hinj : Function.Injective code := Function.LeftInverse.injective (g := decode) fun _ ↦ rfl
  apply (power_le_power_right hHA).trans
  calc
    #A ^ d = #(d.out → A) := by simp only [mk_pi, prod_const, lift_eq_id, id_eq, mk_out]
    _ ≤ _ := Cardinal.mk_le_of_injective hinj
    _ = Cardinal.sum _ := mk_sigma _
    _ ≤ #I * H := (sum_le_mk_mul_iSup _).trans (mul_le_mul' le_rfl (ciSup_le' hQ))
    _ ≤ H := Cardinal.mul_le_of_le hωH (by simpa [I] using le_two_powerlt κ) le_rfl

end TopologyByExample.ShelahWeight

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Endpoint
section _Consolidated_009

/-! # Consequences of regular extraction for the weight of a locally compact space

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

variable {X : Type} [TopologicalSpace X]

/-- Picking one point in each member of a disjoint collection of nonempty regular
opens gives a discrete set with exactly the cardinality of that collection. -/
theorem discrete_of_antichain (U : Set (RegOpen X)) (hd : U.Pairwise Disjoint)
    (hn : ∀ u ∈ U, u ≠ ⊥) : ∃ D : Set X, IsDiscrete D ∧ #D = #U := by
  classical
  choose f hf using fun u : U ↦ Set.ne_empty_iff_nonempty.mp
    (RegOpen.eq_bot_iff'.not.mp (hn u u.property))
  have he (i j : U) (hij : i ≠ j) : f j ∉ i.val.val := by
    intro hj
    have hh := (hd i.property j.property (Subtype.coe_ne_coe.mpr hij)).eq_bot
    have hbot := RegOpen.eq_bot_iff'.mp hh
    exact (show f j ∈ (∅ : Set X) from hbot ▸ (show f j ∈ (i.val ⊓ j.val).val from ⟨hj,hf j⟩)).elim
  have hinj : Function.Injective f := by
    intro i j h
    by_contra hij
    exact he i j hij (h ▸ hf i)
  refine ⟨range f, ?_, Cardinal.mk_range_eq f hinj⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, rfl⟩
  refine ⟨i.val.val, i.val.isOpen, subset_antisymm ?_ (singleton_subset_iff.mpr
    ⟨hf i, mem_range_self _⟩)⟩
  rintro _ ⟨hx, j, rfl⟩
  by_cases hij : i = j
  · simp only [hij, mem_singleton_iff]
  · exact (he i j hij hx).elim

variable [LocallyCompactSpace X] [RegularSpace X]

/-- A small-cellularity bound and a bound on the spread by 2^d imply that the
weight is bounded by 2^d as well. In particular this applies when d is the spread. -/
theorem weight_le_two_pow_of_bounds (d : Cardinal) (hd : ℵ₀ ≤ d)
    (hc : ∀ D : Set (RegOpen X), D.Pairwise Disjoint → (∀ a ∈ D, a ≠ ⊥) → #D ≤ d)
    (hs : ∀ D : Set X, IsDiscrete D → #D ≤ 2 ^ d) : weight X ≤ 2 ^ d := by
  by_contra! h
  have hω := hd.trans (Cardinal.cantor d).le
  let μ : Cardinal := Order.succ ((2 : Cardinal) ^ d)
  let κ := Order.succ d
  have hsκ : κ ≤ 2 ^ d := Order.succ_le_of_lt (Cardinal.cantor d)
  obtain ⟨D, hD, hμD⟩ := exists_discrete_of_regular (X := X) μ κ (isRegular_succ hω)
    (isRegular_succ hd) (hsκ.trans_lt (Order.lt_succ _)) (Order.succ_le_of_lt h)
    (fun U hU hn ↦ Order.lt_succ_of_le (hc U hU hn)) (fun b hb ↦ by
      refine ⟨2 ^ d, Order.lt_succ _, hsκ, Order.le_of_lt_succ hb, ?_⟩
      intro e he
      rw [← power_mul]
      exact power_le_power_left two_ne_zero (mul_le_of_le hd le_rfl (Order.le_of_lt_succ he)))
  exact (Order.lt_succ ((2 : Cardinal) ^ d)).not_ge (hμD.trans (hs D hD))

/-- The weight of a locally compact regular space is at most two to the power
of any infinite upper bound on the cardinalities of its discrete subsets. -/
theorem weight_le_two_pow (s : Cardinal) (hω : ℵ₀ ≤ s)
    (hs : ∀ D : Set X, IsDiscrete D → #D ≤ s) : weight X ≤ 2 ^ s := by
  refine weight_le_two_pow_of_bounds s hω (fun U hu hn ↦ ?_) fun D hd ↦
    (hs D hd).trans (Cardinal.cantor s).le
  obtain ⟨D, hd, he⟩ := discrete_of_antichain U hu hn
  exact he ▸ hs D hd

/-- If the infinite spread is attained on E, every discrete D satisfies
w(X)^|D| ≤ 2^|E|. -/
theorem weight_pow_le_of_attained (E : Set X) (hω : ℵ₀ ≤ #E)
    (hs : ∀ D : Set X, IsDiscrete D → #D ≤ #E) (D : Set X) (hd : IsDiscrete D) :
    weight X ^ #D ≤ 2 ^ #E := by
  apply (power_le_power_right (weight_le_two_pow #E hω hs)).trans
  rw [←power_mul]
  exact power_le_power_left two_ne_zero (mul_le_of_le hω le_rfl (hs D hd))

end TopologyByExample.ShelahWeight

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Cellularity
section _Consolidated_010

/-! # The Erdős–Tarski theorem on singular cellularity

If every antichain of nonzero elements in a complete Boolean algebra has
size below an infinite singular cardinal, their sizes have a uniform bound
strictly below that cardinal.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Function

namespace TopologyByExample.ShelahWeight

private theorem singular_scales (s : Cardinal.{0}) (hω : ℵ₀ ≤ s) (hs : s.ord.cof < s) :
    ∃ r : s.ord.cof.ord.ToType → Cardinal.{0}, (∀ i, r i < s) ∧
      ∀ d < s, ∃ i, d < r i := by
  classical
  let K := s.ord.ToType
  let J := s.ord.cof.ord.ToType
  obtain ⟨S,hco,hcard⟩ := Order.exists_cof_eq K
  have hJS : #J = #S := by simpa [K,J] using hcard.symm
  let e := (Cardinal.eq.mp hJS).some
  let r (i : J) := #(Iic (e i).val)
  have hlt (i : J) : r i < s := by
    have hh : #(Iio (e i).val) < s := by simpa [K] using mk_Iio_lt (e i).val (by simp [K])
    change #(Iic (e i).val) < s
    rw [← Iio_union_right]
    exact (mk_union_le ..).trans_lt (add_lt_of_lt hω hh (by
      simpa using (natCast_lt_aleph0 (n := 1)).trans_le hω))
  refine ⟨r,hlt,?_⟩
  intro d hd
  by_contra! hall
  have hu : (Set.univ : Set K) = ⋃ i : J, Iic (e i).val := by
    symm
    apply Set.eq_univ_of_forall
    intro x
    obtain ⟨y,hy,hxy⟩ := hco x
    exact mem_iUnion.mpr ⟨e.symm ⟨y,hy⟩, by simpa only [Equiv.apply_symm_apply, mem_Iic] using hxy⟩
  have hbad : #(Set.univ : Set K) < s := by
    rw [hu]
    apply mk_iUnion_le_sum_mk.trans_lt
    exact (sum_le_sum _ (fun _ : J => d) hall).trans_lt
      (by rw [sum_const']; exact mul_lt_of_lt hω (by simpa [J] using hs) hd)
  simp only [mk_univ, mk_toType, card_ord, lt_self_iff_false, K] at hbad

private def Below {B : Type} [CompleteBooleanAlgebra B] (b : B) (U : Set B) : Prop :=
  U.Pairwise Disjoint ∧ ∀ x ∈ U, x ≠ ⊥ ∧ x ≤ b

private theorem union_below {B I : Type} [CompleteBooleanAlgebra B] (b : I → B)
    (hb : Pairwise (fun i j => Disjoint (b i) (b j))) (U : I → Set B)
    (hU : ∀ i, Below (b i) (U i)) : Below ⊤ (⋃ i, U i) := by
  constructor
  · intro x hx y hy hne
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    obtain ⟨j,hj⟩ := mem_iUnion.mp hy
    by_cases he : i = j
    · subst j; exact (hU i).1 hi hj hne
    · exact (hb he).mono ((hU i).2 _ hi).2 ((hU j).2 _ hj).2
  · intro x hx
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    exact ⟨((hU i).2 _ hi).1,le_top⟩

private theorem uniform_below {B P : Type} [CompleteBooleanAlgebra B] (s : Cardinal.{0})
    (hω : ℵ₀ ≤ s) (hs : s.ord.cof < s) (b : P → B)
    (hd : Pairwise (fun p q => Disjoint (b p) (b q)))
    (cc : ∀ U : Set B, Below ⊤ U → #U < s)
    (small : ∀ p, ∃ t < s, ∀ U, Below (b p) U → #U ≤ t) :
    ∃ d < s, ∀ p U, Below (b p) U → #U ≤ d := by
  classical
  let J := s.ord.cof.ord.ToType
  obtain ⟨r,hr,unbd⟩ := singular_scales s hω hs
  choose t ht htU using small
  by_contra! h
  let R := {v : P × Set B // Below (b v.1) v.2}
  have next (i : J) (old : ∀ j, j < i → R) :
      ∃ a : R, r i < #a.val.2 ∧ ∀ j (hj : j < i), t (old j hj).val.1 < #a.val.2 := by
    let v (j : Iio i) := t (old j j.property).val.1
    have hv : (⨆ j, v j) < s := Cardinal.iSup_lt_of_lt_cof_ord
      (by simpa [J] using mk_Iio_lt i (by simp [J])) (fun j => ht _)
    obtain ⟨p,U,hu,hsz⟩ := h _ (max_lt (hr i) hv)
    exact ⟨⟨⟨p,U⟩,hu⟩,(le_max_left ..).trans_lt hsz,fun j hj =>
      (le_ciSup (bddAbove_of_small (s := range v)) ⟨j,hj⟩).trans_lt
        ((le_max_right ..).trans_lt hsz)⟩
  let A (i : J) : R := wellFounded_lt.fix (C := fun _ : J => R)
    (fun j prev => (next j prev).choose) i
  have spec (i : J) : r i < #(A i).val.2 ∧ ∀ j < i, t (A j).val.1 < #(A i).val.2 := by
    have eqn : A i = (next i (fun j _ => A j)).choose := WellFounded.fix_eq ..
    exact eqn ▸ (next i (fun j _ => A j)).choose_spec
  have inj : Injective (fun i => (A i).val.1) := by
    have hm : StrictMono (fun i => t (A i).val.1) := fun i j hij =>
      ((spec j).2 i hij).trans_le (htU _ _ (A j).property)
    exact fun _ _ he => hm.injective (congrArg t he)
  let U (i : J) := (A i).val.2
  have hu := union_below (fun i => b (A i).val.1)
    (fun _ _ hne => hd (inj.ne hne)) U fun i => (A i).property
  obtain ⟨i,hi⟩ := unbd _ (cc _ hu)
  exact hi.not_ge ((spec i).1.le.trans (mk_le_mk_of_subset (subset_iUnion U i)))

private theorem cover_bound {B P : Type} [CompleteBooleanAlgebra B] (b : P → B)
    (hcov : sSup (range b) = ⊤) (d : Cardinal)
    (hu : ∀ p U, Below (b p) U → #U ≤ d) (A : Set B) (hA : Below ⊤ A) :
    #A ≤ #P * d := by
  classical
  have pick (a : A) : ∃ p, a.val ⊓ b p ≠ ⊥ := by
    by_contra! h
    have he : Disjoint a.val (sSup (range b)) := disjoint_sSup_iff.mpr (by
      rintro _ ⟨p,rfl⟩; exact disjoint_iff.mpr (h p))
    exact (hA.2 _ a.property).1 (by simpa only [hcov, disjoint_top] using he)
  choose p hp using pick
  let U (i : P) := {a : A | p a = i}
  have hB (i : P) : #(U i) ≤ d := by
    let f (a : U i) := a.val.val ⊓ b i
    have hn (a : U i) : f a ≠ ⊥ := by
      have he : p a.val = i := a.property
      simpa only [ne_eq, he] using hp a.val
    have hd {a c : U i} (he : a ≠ c) : Disjoint (f a) (f c) :=
      (hA.1 a.val.property c.val.property (fun eq => he (Subtype.ext (Subtype.ext eq)))).mono
        inf_le_left inf_le_left
    have hinj : Injective f := by
      intro a c e
      by_contra ne
      have hh := hd ne
      rw [← e] at hh
      exact hn a (disjoint_self.mp hh)
    have hv : Below (b i) (range f) := by
      constructor
      · rintro _ ⟨a,rfl⟩ _ ⟨c,rfl⟩ e
        exact hd fun h => e (congrArg f h)
      · rintro _ ⟨a,rfl⟩
        exact ⟨hn a,inf_le_right⟩
    exact (mk_range_eq f hinj).ge.trans (hu i _ hv)
  have hh : (Set.univ : Set A) = ⋃ i, U i := by
    symm; exact Set.eq_univ_of_forall fun a => mem_iUnion.mpr ⟨p a,rfl⟩
  calc
    #A = #(⋃ i, U i) := by rw [← hh,mk_univ]
    _ ≤ _ := mk_iUnion_le_sum_mk
    _ ≤ sum (fun _ : P => d) := sum_le_sum _ _ hB
    _ = _ := sum_const' _ _

/-- Erdős–Tarski's singular cellularity theorem for complete Boolean algebras. -/
theorem singular_cellularity_bound {B : Type} [CompleteBooleanAlgebra B]
    (s : Cardinal.{0}) (hs : s.IsSingular)
    (hcc : ∀ U : Set B, U.Pairwise Disjoint → (∀ x ∈ U, x ≠ ⊥) → #U < s) :
    ∃ d < s, ∀ U : Set B, U.Pairwise Disjoint → (∀ x ∈ U, x ≠ ⊥) → #U ≤ d := by
  classical
  have cc (U : Set B) (h : Below ⊤ U) : #U < s :=
    hcc _ h.1 fun x hx => (h.2 x hx).1
  let small (x : B) := ∃ t < s, ∀ U, Below x U → #U ≤ t
  have mono {x y : B} (h : x ≤ y) : small y → small x := by
    rintro ⟨t,ht,hu⟩
    exact ⟨t,ht,fun U hh => hu U ⟨hh.1,fun z hz => ⟨(hh.2 z hz).1,((hh.2 z hz).2).trans h⟩⟩⟩
  let S := {x : B | small x}
  have dense : sSup S = ⊤ := by
    by_contra hh
    let q := (sSup S)ᶜ
    have hq : q ≠ ⊥ := by simpa [q] using hh
    have rich {x : B} (hx : x ≤ q) (hn : x ≠ ⊥) (t : Cardinal) (ht : t < s) :
        ∃ U, Below x U ∧ t < #U := by
      by_contra! hnU
      have hxs : x ∈ S := ⟨t,ht,hnU⟩
      exact hn (disjoint_self.mp (disjoint_compl_right.mono (le_sSup hxs) hx))
    let J := s.ord.cof.ord.ToType
    obtain ⟨r,hr,unbd⟩ := singular_scales s hs.aleph0_le hs.cof_ord_lt
    obtain ⟨V,hV,hsize⟩ := rich le_rfl hq s.ord.cof hs.cof_ord_lt
    obtain ⟨e⟩ := (le_def J V).mp (by simpa only [mk_toType, card_ord, J] using hsize.le)
    let b (j : J) := (e j).val
    have hd : Pairwise (fun i j => Disjoint (b i) (b j)) :=
      fun i j h => hV.1 (e i).property (e j).property
        (fun hh => h (e.injective (Subtype.ext hh)))
    choose U hU hcard using fun j => rich ((hV.2 _ (e j).property).2)
      ((hV.2 _ (e j).property).1) (r j) (hr j)
    have hu := union_below b hd U hU
    obtain ⟨j,hj⟩ := unbd _ (cc _ hu)
    exact hj.not_ge ((hcard j).le.trans (mk_le_mk_of_subset (subset_iUnion U j)))
  obtain ⟨D,hD,hb,hcov⟩ := disjoint_refinement_sup S
  have hd : Pairwise (fun i j : D => Disjoint i.val j.val) :=
    fun i j hij => hD i.property j.property (Subtype.coe_ne_coe.mpr hij)
  obtain ⟨d,hd',hdu⟩ := uniform_below s hs.aleph0_le hs.cof_ord_lt (fun i : D => i.val)
    hd cc fun p => by
      obtain ⟨b,h,hh⟩ := (hb _ p.property).2
      exact mono hh h
  refine ⟨#D * d,mul_lt_of_lt hs.aleph0_le (hcc _ hD fun x hx => (hb x hx).1) hd',?_⟩
  intro U hU hn
  apply cover_bound (fun i : D => i.val) _ d hdu _ ⟨hU,fun x hx => ⟨hn x hx,le_top⟩⟩
  simpa only [Subtype.range_coe_subtype, ofPred_mem_eq] using hcov.trans dense

end TopologyByExample.ShelahWeight

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Weight.Bound
section _Consolidated_011

/-! # Reduction of the weight-power inequality to singular strong-limit spread attainment

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahWeight

variable {X : Type} [TopologicalSpace X]

/-- Any discrete set has size at most the spread. -/
theorem mk_le_spread {D : Set X} (hd : IsDiscrete D) : #D ≤ spread X := by
  unfold spread
  refine (le_csSup (s := {κ : Cardinal | ∃ E : Set X, DiscreteTopology E ∧ #E = κ}) ?_
    ⟨D, isDiscrete_iff_discreteTopology.mp hd, rfl⟩).trans
    (le_max_right _ _)
  exact ⟨#X, by rintro _ ⟨E, _, rfl⟩; exact mk_set_le E⟩

variable [T2Space X] [Infinite X]

/-- Every cardinal strictly below the spread is bounded by a realized discrete size. -/
theorem discrete_cofinal {d : Cardinal} (h : d < spread X) :
    ∃ D : Set X, IsDiscrete D ∧ d ≤ #D := by
  by_cases hw : d ≤ ℵ₀
  · obtain ⟨D, hD, hd⟩ := exists_infinite_discreteTopology X
    exact ⟨D, isDiscrete_iff_discreteTopology.mpr hd, hw.trans (aleph0_le_mk_set.mpr hD)⟩
  by_contra! hn
  apply h.not_ge
  apply max_le (le_of_not_ge hw) (csSup_le ?_ ?_)
  · exact ⟨0, ∅, inferInstance, by simp only [mk_eq_zero]⟩
  · rintro _ ⟨D, hd, rfl⟩
    exact (hn D (isDiscrete_iff_discreteTopology.mpr hd)).le

/-- The suprema of weight powers and of binary powers over discrete subspaces,
in the exact form needed for the open-set counting argument. -/
theorem weight_power_bound [LocallyCompactSpace X]
    (hSL : (spread X).IsSingular → (spread X).IsStrongLimit →
      ∃ E : Set X, IsDiscrete E ∧ spread X ≤ #E) :
    (⨆ D : {s : Set X // IsDiscrete s}, (weight X) ^ #D.val) ≤
      ⨆ E : {s : Set X // IsDiscrete s}, (2 : Cardinal) ^ #E.val := by
  classical
  let s := spread X
  let P := ⨆ E : {s : Set X // IsDiscrete s}, (2 : Cardinal) ^ #E.val
  have hωs : ℵ₀ ≤ s := aleph0_le_spread X
  have leP {E : Set X} (hE : IsDiscrete E) : (2 : Cardinal) ^ #E ≤ P :=
    le_ciSup bddAbove_of_small (⟨E, hE⟩ : {t : Set X // IsDiscrete t})
  by_cases hatt : ∃ E : Set X, IsDiscrete E ∧ s ≤ #E
  · obtain ⟨E, he, hsE⟩ := hatt
    exact ciSup_le' fun D ↦ (weight_pow_le_of_attained E (hωs.trans hsE)
      (fun F hf ↦ (mk_le_spread hf).trans hsE) D.val D.property).trans (leP he)
  have hds {D : Set X} (hd : IsDiscrete D) : #D < s :=
    lt_of_not_ge (fun h ↦ hatt ⟨D, hd, h⟩)
  have hcs (U : Set (RegOpen X)) (hu : U.Pairwise Disjoint) (hn : ∀ u ∈ U, u ≠ ⊥) : #U < s := by
    obtain ⟨D, hd, he⟩ := discrete_of_antichain U hu hn
    exact he ▸ hds hd
  have hω : ℵ₀ < s := by
    obtain ⟨D, hD, hd⟩ := exists_infinite_discreteTopology X
    exact (aleph0_le_mk_set.mpr hD).trans_lt (hds (isDiscrete_iff_discreteTopology.mpr hd))
  by_cases hr : s.IsRegular
  · let H := (2 : Cardinal) ^< s
    have hsH : s ≤ H := le_two_powerlt s
    have hp := powerlt_closed_of_regular hr hω
    have hw : weight X ≤ H := by
      by_contra! h
      obtain ⟨D, hd, hD⟩ := exists_discrete_of_regular (X := X) (succ H) s
        (isRegular_succ (hωs.trans hsH)) hr (hsH.trans_lt (lt_succ H)) (succ_le_of_lt h)
        hcs (fun θ hθ ↦ ⟨H, lt_succ _, hsH, le_of_lt_succ hθ, hp⟩)
      exact (hds hd).not_ge (hsH.trans ((le_succ H).trans hD))
    have hHP : H ≤ P := powerlt_le.mpr fun d hd ↦ by
      obtain ⟨D, hD, he⟩ := discrete_cofinal (X := X) hd
      exact (power_le_power_left two_ne_zero he).trans (leP hD)
    exact ciSup_le' fun D ↦ ((power_le_power_right hw).trans (hp _ (hds D.property))).trans hHP
  · have hs : s.IsSingular := ⟨hωs, fun h ↦ hr ⟨hωs, h.ge⟩⟩
    have hns : ¬ s.IsStrongPrelimit := fun hh ↦ hatt (hSL hs ⟨(aleph0_pos.trans_le hωs).ne', hh⟩)
    obtain ⟨t, hts, hst⟩ := not_isStrongPrelimit_iff.mp hns
    obtain ⟨c, hcs', hb⟩ := singular_cellularity_bound s hs hcs
    apply ciSup_le'
    intro D
    let d := max (max t c) (max ℵ₀ (#D.val))
    have hd : d < s := max_lt (max_lt hts hcs') (max_lt hω (hds D.property))
    obtain ⟨E, he, hdE⟩ := discrete_cofinal (X := X) hd
    have hcE : c ≤ #E := (le_max_right _ _).trans ((le_max_left _ _).trans hdE)
    have htE : t ≤ #E := (le_max_left _ _).trans ((le_max_left _ _).trans hdE)
    have hωE : ℵ₀ ≤ #E := (le_max_left _ _).trans ((le_max_right _ _).trans hdE)
    have hDE : #D.val ≤ #E := (le_max_right _ _).trans ((le_max_right _ _).trans hdE)
    have hsize := weight_le_two_pow_of_bounds (X := X) (#E) hωE
      (fun U hu hn ↦ (hb U hu hn).trans hcE)
      (fun F hf ↦ (hds hf).le.trans (hst.trans (power_le_power_left two_ne_zero htE)))
    apply (power_le_power_right hsize).trans
    rw [←power_mul]
    exact (power_le_power_left two_ne_zero (mul_le_of_le hωE le_rfl hDE)).trans (leP he)

end TopologyByExample.ShelahWeight

end
end _Consolidated_011
