/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Spaces.OmegaOne
import Mathlib.Topology.UniformSpace.UniformEmbedding
import Mathlib.Topology.Sequences
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# An `ω`-narrow group that is not a PT-group

Let `Σ` be the group of the functions `ω₁ → ZMod 2` with bounded support, with the topology of
pointwise convergence, and let `N` be the Boolean group on the finite subsets of `ω₁`. For
`ξ ∉ F ∪ F'` write `F ∼ F'` if `F` and `F'` have the same size and the same elements below `ξ`. The
number, modulo two, of the members of `n ∈ N` with `F ∼ F'` is a homomorphism `c ξ F`. We give `N`
the topology in which, for fixed `ξ` and for fixed `F`, the family of all these numbers is a
continuous map to a discrete group. The group `Σ × N` is Hausdorff and `ω`-narrow.

The map that is one at `(x, n)` if there is `F` contained in the support of `x` with `c ξ F n = 1`
for all `ξ ∉ F`, and zero otherwise, is continuous. In a group that is the Dieudonné completion, the
elements of `Σ` with finite support would have a cluster point as the supports increase, because `Σ`
is sequentially compact. Near this point the map takes both values, although translation by
elements of `N` near zero is uniformly small; this is a contradiction. This answers TBE-OP-0234,
which comes from *Topological Groups and Related Structures* by Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.NarrowNotPT

open ArhangelskiiTkachenkoGroups2

section Induced

variable {A J H : Type} [AddCommGroup A] [AddCommGroup H]

/-- The coarsest topology for which the homomorphisms to a discrete group are continuous. -/
private abbrev top (ψ : J → A →+ H) : TopologicalSpace A := ⨅ j, .induced (ψ j) ⊥

private theorem hasBasis (ψ : J → A →+ H) (a : A) :
    (@nhds A (top ψ) a).HasBasis (fun T : Set J ↦ T.Finite)
      fun T ↦ ⋂ j ∈ T, {b | ψ j b = ψ j a} := by
  have h : @nhds A (top ψ) a = ⨅ j, 𝓟 {b | ψ j b = ψ j a} := by
    rw [nhds_iInf]
    refine iInf_congr fun j ↦ ?_
    rw [@nhds_induced H A ⊥ (ψ j) a, @nhds_discrete H ⊥ (@DiscreteTopology.mk H ⊥ rfl), comap_pure]
    rfl
  rw [h]
  exact hasBasis_iInf_principal_finite _

private theorem isTopologicalAddGroup (ψ : J → A →+ H) : @IsTopologicalAddGroup A (top ψ) _ := by
  refine isTopologicalAddGroup_iInf fun j ↦ ?_
  let : TopologicalSpace H := ⊥
  have : DiscreteTopology H := ⟨rfl⟩
  exact isTopologicalAddGroup_induced (ψ j)

private theorem t2 (ψ : J → A →+ H) (h : ∀ a, (∀ j, ψ j a = 0) → a = 0) :
    @T2Space A (top ψ) := by
  let : TopologicalSpace A := top ψ
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨j, hj⟩ : ∃ j, ψ j a ≠ ψ j b := by
    by_contra! hcon
    exact hab (sub_eq_zero.1 (h _ fun j ↦ by rw [map_sub, hcon j, sub_self]))
  have ho (c : A) : IsOpen {b | ψ j b = ψ j c} := by
    refine isOpen_iff_mem_nhds.2 fun d hd ↦ (hasBasis ψ d).mem_iff.2 ⟨{j}, finite_singleton j, ?_⟩
    intro b hb
    exact (mem_iInter₂.1 hb j rfl).trans hd
  exact ⟨_, _, ho a, ho b, rfl, rfl, disjoint_left.2 fun x h1 h2 ↦
    hj ((show ψ j x = ψ j a from h1).symm.trans h2)⟩

private theorem narrow (ψ : J → A →+ H) (hc : ∀ j, (range (ψ j)).Countable) :
    letI : TopologicalSpace (Multiplicative A) := (top ψ : TopologicalSpace A)
    IsOmegaNarrowGroup (Multiplicative A) := by
  let : TopologicalSpace A := top ψ
  have := isTopologicalAddGroup ψ
  let : TopologicalSpace (Multiplicative A) := (top ψ : TopologicalSpace A)
  refine ⟨inferInstanceAs (IsTopologicalGroup (Multiplicative A)), fun U hU h1 ↦ ?_⟩
  obtain ⟨T, hT, hTU⟩ := (hasBasis ψ 0).mem_iff.1 (hU.mem_nhds h1 : U ∈ @nhds A (top ψ) 0)
  have := hT.to_subtype
  let q : A → (T → H) := fun a j ↦ ψ j.val a
  have hq : (range q).Countable := (Set.countable_univ_pi fun j : T ↦ hc j.val).mono (by
    rintro _ ⟨a, rfl⟩ j -
    exact ⟨a, rfl⟩)
  have := hq.to_subtype
  refine ⟨range fun y : range q ↦ Multiplicative.ofAdd y.property.choose, countable_range _,
    eq_univ_of_forall fun g ↦ ?_⟩
  let y : range q := ⟨q g.toAdd, mem_range_self _⟩
  have hy : q y.property.choose = q g.toAdd := y.property.choose_spec
  refine mem_iUnion₂.2
    ⟨_, mem_range_self y, Multiplicative.ofAdd (g.toAdd - y.property.choose), ?_, ?_⟩
  · refine hTU (mem_iInter₂.2 fun j hj ↦ ?_)
    change ψ j (g.toAdd - y.property.choose) = ψ j 0
    rw [map_sub, map_zero, sub_eq_zero]
    exact (congrFun hy ⟨j, hj⟩).symm
  · exact add_sub_cancel (y.property.choose) g.toAdd

private theorem countable_range_of_single {α : Type} (φ : (α →₀ ZMod 2) →+ H)
    (h : (range fun a ↦ φ (Finsupp.single a 1)).Countable) : (range φ).Countable := by
  have := h.to_subtype
  refine (countable_range fun m : Multiset (range fun a ↦ φ (Finsupp.single a 1)) ↦
    (m.map Subtype.val).sum).mono ?_
  rintro _ ⟨x, rfl⟩
  induction x using Finsupp.induction_linear with
  | zero => exact ⟨0, by simp⟩
  | add x y hx hy =>
    obtain ⟨m, hm⟩ := hx
    obtain ⟨n, hn⟩ := hy
    refine ⟨m + n, ?_⟩
    simp only at hm hn ⊢
    rw [Multiset.map_add, Multiset.sum_add, hm, hn, map_add]
  | single a b =>
    rcases (by decide : ∀ b : ZMod 2, b = 0 ∨ b = 1) b with rfl | rfl
    · exact ⟨0, by simp⟩
    · exact ⟨{⟨_, a, rfl⟩}, by simp⟩

end Induced

/-- The finite subsets of `ω₁`. -/
private abbrev E : Type := Finset OmegaOne

/-- Two finite sets agree below `ξ` and have the same size. -/
private def Rel (ξ : OmegaOne) (F F' : E) : Prop :=
  ξ ∉ F ∧ ξ ∉ F' ∧ F.card = F'.card ∧ ∀ i < ξ, i ∈ F ↔ i ∈ F'

private theorem Rel.eq_of_lt {ξ : OmegaOne} {F F' : E} (h : Rel ξ F F') (hF : ∀ i ∈ F', i < ξ) :
    F = F' :=
  (Finset.eq_of_subset_of_card_le (fun i hi ↦ (h.2.2.2 i (hF i hi)).2 hi) h.2.2.1.le).symm

open Classical in
/-- The parity of the number of members that agree with `F`. -/
private noncomputable def c (ξ : OmegaOne) (F : E) : (E →₀ ZMod 2) →+ ZMod 2 :=
  Finsupp.liftAddHom fun F' ↦ if Rel ξ F F' then AddMonoidHom.id _ else 0

open Classical in
private theorem c_apply (ξ : OmegaOne) (F : E) (n : E →₀ ZMod 2) :
    c ξ F n = ∑ F' ∈ n.support, if Rel ξ F F' then n F' else 0 := by
  rw [c, Finsupp.liftAddHom_apply]
  refine Finset.sum_congr rfl fun F' _ ↦ ?_
  dsimp only
  split_ifs <;> rfl

open Classical in
private theorem c_single (ξ : OmegaOne) (F F' : E) :
    c ξ F (Finsupp.single F' 1) = if Rel ξ F F' then 1 else 0 := by
  rw [c, Finsupp.liftAddHom_apply_single]
  split_ifs <;> rfl

/-- `ξ` is above all members of members of `n`. -/
private def Bd (ξ : OmegaOne) (n : E →₀ ZMod 2) : Prop := ∀ F ∈ n.support, ∀ i ∈ F, i < ξ

private theorem mem_of_c_ne {ξ : OmegaOne} {n : E →₀ ZMod 2} (h : Bd ξ n) {F : E}
    (hc : c ξ F n ≠ 0) : F ∈ n.support := by
  rw [c_apply] at hc
  obtain ⟨F', hF', h1⟩ := Finset.exists_ne_zero_of_sum_ne_zero hc
  have h2 : Rel ξ F F' := by
    by_contra h'
    exact h1 (ite_eq_right h')
  rwa [h2.eq_of_lt (h F' hF')]

private theorem c_of_mem {ξ : OmegaOne} {n : E →₀ ZMod 2} (h : Bd ξ n) {F : E}
    (hF : F ∈ n.support) : c ξ F n = n F := by
  have h0 : ξ ∉ F := fun h' ↦ (h F hF ξ h').ne rfl
  rw [c_apply, Finset.sum_eq_single_of_mem F hF, ite_eq_left ⟨h0, h0, rfl, fun _ _ ↦ Iff.rfl⟩]
  exact fun F' hF' hne ↦ ite_eq_right fun h' ↦ hne (h'.eq_of_lt (h F' hF')).symm

private theorem exists_bd (s : Set OmegaOne) (hs : s.Countable) (n : E →₀ ZMod 2) :
    ∃ ξ, Bd ξ n ∧ ∀ i ∈ s, i < ξ := by
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
    (hs.union (n.support.countable_toSet.biUnion fun F _ ↦ F.countable_toSet))
  obtain ⟨ξ, hξ⟩ := exists_gt β
  exact ⟨ξ, fun F hF i hi ↦ (hβ (Or.inr (mem_iUnion₂.2 ⟨F, hF, hi⟩))).trans_lt hξ,
    fun i hi ↦ (hβ (Or.inl hi)).trans_lt hξ⟩

/-- The functions with bounded support. -/
private def Sig : AddSubgroup (OmegaOne → ZMod 2) where
  carrier := {x | ∃ β, ∀ i, β < i → x i = 0}
  zero_mem' := ⟨⊥, fun _ _ ↦ rfl⟩
  add_mem' := by
    rintro x y ⟨β, hβ⟩ ⟨γ, hγ⟩
    exact ⟨max β γ, fun i hi ↦ by
      rw [Pi.add_apply, hβ i ((le_max_left _ _).trans_lt hi),
        hγ i ((le_max_right _ _).trans_lt hi), add_zero]⟩
  neg_mem' := by
    rintro x ⟨β, hβ⟩
    exact ⟨β, fun i hi ↦ by rw [Pi.neg_apply, hβ i hi, neg_zero]⟩

/-- The group. -/
private abbrev G : Type := Sig × (E →₀ ZMod 2)

/-- The values of the homomorphisms. -/
private abbrev H : Type := E × OmegaOne → ZMod 2

/-- The coordinates of the first factor, and the numbers `c ξ F` for fixed `ξ` or fixed `F`. -/
private noncomputable def ψ : OmegaOne ⊕ OmegaOne ⊕ E → G →+ H
  | .inl i => AddMonoidHom.mk' (fun g _ ↦ g.1.val i) fun _ _ ↦ rfl
  | .inr (.inl ξ) => AddMonoidHom.mk' (fun g p ↦ c ξ p.1 g.2) fun g h ↦ funext fun p ↦
      map_add (c ξ p.1) g.2 h.2
  | .inr (.inr F) => AddMonoidHom.mk' (fun g p ↦ c p.2 F g.2) fun g h ↦ funext fun p ↦
      map_add (c p.2 F) g.2 h.2

private theorem ψ_coord {i : OmegaOne} {g h : G} : ψ (.inl i) g = ψ (.inl i) h ↔
    g.1.val i = h.1.val i :=
  ⟨fun H ↦ congrFun H (∅, i), fun H ↦ funext fun _ ↦ H⟩

private theorem ψ_left {ξ : OmegaOne} {g h : G} : ψ (.inr (.inl ξ)) g = ψ (.inr (.inl ξ)) h ↔
    ∀ F, c ξ F g.2 = c ξ F h.2 :=
  ⟨fun H F ↦ congrFun H (F, ξ), fun H ↦ funext fun p ↦ H p.1⟩

private theorem ψ_right {F : E} {g h : G} : ψ (.inr (.inr F)) g = ψ (.inr (.inr F)) h ↔
    ∀ ξ, c ξ F g.2 = c ξ F h.2 :=
  ⟨fun H ξ ↦ congrFun H (F, ξ), fun H ↦ funext fun p ↦ H p.2⟩

private theorem countable_ψ (j) : (range (ψ j)).Countable := by
  classical
  rcases j with i | ξ | F
  · refine (Set.finite_range fun (a : ZMod 2) (_ : E × OmegaOne) ↦ a).countable.mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨g.1.val i, rfl⟩
  · let φ : (E →₀ ZMod 2) →+ H := AddMonoidHom.mk' (fun n p ↦ c ξ p.1 n) fun g h ↦ funext fun p ↦
      map_add (c ξ p.1) g h
    have h1 : (range φ).Countable := by
      refine countable_range_of_single φ ?_
      have := (OmegaOne.countable_Iio ξ).to_subtype
      -- the value depends on the size, the part below `ξ`, and whether `ξ` is a member
      let q : E → ℕ × Finset (Iio ξ) × Bool := fun F ↦
        (F.card, F.subtype (· ∈ Iio ξ), decide (ξ ∈ F))
      have hq : ∀ F F', q F = q F' → φ (Finsupp.single F 1) = φ (Finsupp.single F' 1) := by
        intro F F' h
        simp only [q, Prod.mk.injEq, decide_eq_decide] at h
        obtain ⟨h1, h2, h3⟩ := h
        have h4 : ∀ i < ξ, i ∈ F ↔ i ∈ F' := fun i hi ↦ by
          have := Finset.ext_iff.1 h2 ⟨i, hi⟩
          simpa using this
        funext p
        change c ξ p.1 _ = c ξ p.1 _
        rw [c_single, c_single]
        refine if_congr ?_ rfl rfl
        rw [Rel, Rel, h1, h3]
        exact and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          forall₂_congr fun i hi ↦ by rw [h4 i hi]
      refine (countable_range fun y : range q ↦ φ (Finsupp.single y.property.choose 1)).mono ?_
      rintro _ ⟨F, rfl⟩
      exact ⟨⟨q F, F, rfl⟩, hq _ _ (Exists.choose_spec (⟨F, rfl⟩ : ∃ F', q F' = q F))⟩
    refine h1.mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨g.2, rfl⟩
  · let φ : (E →₀ ZMod 2) →+ H := AddMonoidHom.mk' (fun n p ↦ c p.2 F n) fun g h ↦ funext fun p ↦
      map_add (c p.2 F) g h
    have h1 : (range φ).Countable := by
      refine countable_range_of_single φ ?_
      obtain ⟨β, hβ⟩ := F.bddAbove
      let u : OmegaOne → H := fun ρ p ↦ if p.2 ∉ F ∧ p.2 < ρ then 1 else 0
      refine (((OmegaOne.countable_Iic β).image u).insert (φ (Finsupp.single F 1)) |>.insert 0).mono
        ?_
      rintro _ ⟨F', rfl⟩
      by_cases hF : F' = F
      · exact Or.inr (Or.inl (by rw [hF]))
      by_cases hcard : F.card = F'.card
      · right
        right
        have hex : ∃ i, ¬ (i ∈ F ↔ i ∈ F') := by
          by_contra! h
          exact hF (Finset.ext h).symm
        obtain ⟨ρ, hρ, hmin⟩ := (wellFounded_lt (α := OmegaOne)).has_min
          {i | ¬ (i ∈ F ↔ i ∈ F')} hex
        have hbelow : ∀ i < ρ, i ∈ F ↔ i ∈ F' := fun i hi ↦ by
          by_contra h
          exact hmin i h hi
        refine ⟨ρ, ?_, ?_⟩
        · by_contra h
          have h' : β < ρ := not_le.1 h
          refine hF (Finset.eq_of_subset_of_card_le (fun i hi ↦ ?_) hcard.ge).symm
          exact (hbelow i ((hβ hi).trans_lt h')).1 hi
        · funext p
          change (if p.2 ∉ F ∧ p.2 < ρ then 1 else 0) = c p.2 F (Finsupp.single F' 1)
          rw [c_single]
          refine if_congr ⟨fun ⟨h1, h2⟩ ↦ ⟨h1, fun h ↦ h1 ((hbelow _ h2).2 h), hcard,
            fun i hi ↦ hbelow i (hi.trans h2)⟩, fun h ↦ ⟨h.1, ?_⟩⟩ rfl rfl
          rcases lt_trichotomy p.2 ρ with h2 | h2 | h2
          · exact h2
          · exact (hρ (h2 ▸ ⟨fun h' ↦ (h.1 h').elim, fun h' ↦ (h.2.1 h').elim⟩)).elim
          · exact (hρ (h.2.2.2 ρ h2)).elim
      · left
        funext p
        change c p.2 F (Finsupp.single F' 1) = 0
        rw [c_single, ite_eq_right fun h ↦ hcard h.2.2.1]
    refine h1.mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨g.2, rfl⟩

private noncomputable instance (priority := 2000) topG : TopologicalSpace G := top ψ

private noncomputable instance : TopologicalSpace (Multiplicative G) := topG

private theorem t2G : T2Space G := by
  refine t2 ψ fun g hg ↦ Prod.ext (Subtype.ext (funext fun i ↦ ?_)) ?_
  · exact ψ_coord.1 ((hg (.inl i)).trans (map_zero (ψ (.inl i))).symm)
  · obtain ⟨ξ, hξ, -⟩ := exists_bd ∅ countable_empty g.2
    ext F
    by_contra hF
    have hF' : F ∈ g.2.support := Finsupp.mem_support_iff.2 hF
    refine hF ((c_of_mem hξ hF').symm.trans ?_)
    exact (ψ_left.1 ((hg (.inr (.inl ξ))).trans (map_zero (ψ (.inr (.inl ξ)))).symm) F).trans
      (map_zero _)

/-- All numbers `c ξ F n` are one. -/
private def PF (F : E) (n : E →₀ ZMod 2) : Prop := ∀ ξ ∉ F, c ξ F n = 1

private theorem PF.mem {F : E} {n : E →₀ ZMod 2} (h : PF F n) : F ∈ n.support := by
  obtain ⟨ξ, hξ, h1⟩ := exists_bd F F.countable_toSet n
  exact mem_of_c_ne hξ (by
    rw [h ξ fun h' ↦ (h1 ξ h').ne rfl]
    exact one_ne_zero)

private def Q (g : G) : Prop := ∃ F, PF F g.2 ∧ ∀ i ∈ F, g.1.val i ≠ 0

open Classical in
/-- The function without extension. -/
private noncomputable def f (g : G) : ℝ := if Q g then 1 else 0

private theorem continuous_f : Continuous f := by
  classical
  refine continuous_iff_continuousAt.2 fun g ↦ ?_
  obtain ⟨β, hβ⟩ := g.1.property
  obtain ⟨ξ, hξ, hβξ⟩ := exists_bd {β} (countable_singleton β) g.2
  have h0 : g.1.val ξ = 0 := hβ ξ (hβξ β rfl)
  refine (continuousAt_const (y := f g)).congr ?_
  refine (hasBasis ψ g).mem_iff.2 ⟨{.inl ξ, .inr (.inl ξ)} ∪
    ((fun F ↦ .inr (.inr F)) '' (g.2.support : Set E) ∪
      ⋃ F ∈ g.2.support, .inl '' (F : Set OmegaOne)), ?_, fun h hh ↦ ?_⟩
  · exact (toFinite _).union ((Finset.finite_toSet _).image _ |>.union
      (g.2.support.finite_toSet.biUnion fun F _ ↦ F.finite_toSet.image _))
  · replace hh := mem_iInter₂.1 hh
    have h1 : h.1.val ξ = 0 := (ψ_coord.1 (hh (.inl ξ) (by simp))).trans h0
    have h2 := ψ_left.1 (hh (.inr (.inl ξ)) (by simp))
    have key : ∀ F ∈ g.2.support, (PF F h.2 ∧ ∀ i ∈ F, h.1.val i ≠ 0) ↔
        (PF F g.2 ∧ ∀ i ∈ F, g.1.val i ≠ 0) := fun F hF ↦ by
      have h3 := ψ_right.1 (hh (.inr (.inr F)) (Or.inr (Or.inl ⟨F, hF, rfl⟩)))
      have h4 : ∀ i ∈ F, h.1.val i = g.1.val i := fun i hi ↦
        ψ_coord.1 (hh (.inl i) (Or.inr (Or.inr (mem_iUnion₂.2 ⟨F, hF, i, hi, rfl⟩))))
      refine and_congr (forall₂_congr fun ξ _ ↦ by rw [h3 ξ]) (forall₂_congr fun i hi ↦ by
        rw [h4 i hi])
    have : Q g ↔ Q h := by
      refine exists_congr fun F ↦ ⟨fun hF ↦ (key F hF.1.mem).2 hF, fun hF ↦ ?_⟩
      refine (key F (mem_of_c_ne hξ ?_)).1 hF
      rw [← h2 F, hF.1 ξ fun h' ↦ hF.2 ξ h' h1]
      exact one_ne_zero
    exact if_congr this rfl rfl

open Classical in
/-- The characteristic function of a finite set. -/
private noncomputable def χ (F : E) : Sig :=
  ⟨fun i ↦ if i ∈ F then 1 else 0, by
    obtain ⟨β, hβ⟩ := F.bddAbove
    exact ⟨β, fun i hi ↦ ite_eq_right fun h ↦ (hβ h).not_gt hi⟩⟩

private theorem f_zero (x : Sig) : f (x, 0) = 0 :=
  ite_eq_right fun ⟨F, hF, _⟩ ↦ by simpa using hF.mem

private theorem f_one {B F : E} (h : F ⊆ B) : f (χ B, Finsupp.single F 1) = 1 := by
  classical
  refine ite_eq_left ⟨F, fun ξ hξ ↦ ?_, fun i hi ↦ ?_⟩
  · rw [c_single, ite_eq_left ⟨hξ, hξ, rfl, fun _ _ ↦ Iff.rfl⟩]
  · change (if i ∈ B then (1 : ZMod 2) else 0) ≠ 0
    rw [ite_eq_left (h hi)]
    exact one_ne_zero

/-- The first factor is sequentially compact. -/
private theorem isSeqCompact : IsSeqCompact (range fun x : Sig ↦ ((x, 0) : G)) := by
  classical
  intro x hx
  choose y hy using hx
  choose β hβ using fun n ↦ (y n).property
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
  have := (OmegaOne.countable_Iic γ).to_subtype
  let ext : (Iic γ → ZMod 2) → Sig := fun z ↦
    ⟨fun i ↦ if h : i ≤ γ then z ⟨i, h⟩ else 0, γ, fun i hi ↦ dite_eq_right hi.not_ge⟩
  have hext : Continuous fun z ↦ ((ext z, 0) : G) := by
    refine continuous_iff_continuousAt.2 fun z ↦ ((hasBasis ψ _).tendsto_right_iff).2 fun T hT ↦ ?_
    simp only [mem_iInter]
    refine (Filter.eventually_all_finite hT).2 fun j _ ↦ ?_
    rcases j with i | ξ | F
    · by_cases hi : i ≤ γ
      · have h1 : ∀ᶠ w in 𝓝 z, w ⟨i, hi⟩ = z ⟨i, hi⟩ :=
          (continuous_apply (⟨i, hi⟩ : Iic γ)).continuousAt.eventually
            ((isOpen_discrete {z ⟨i, hi⟩}).mem_nhds rfl)
        filter_upwards [h1] with w hw
        refine ψ_coord.2 ?_
        change (if h : i ≤ γ then w ⟨i, h⟩ else 0) = if h : i ≤ γ then z ⟨i, h⟩ else 0
        rw [dite_eq_left hi, dite_eq_left hi, hw]
      · refine Eventually.of_forall fun w ↦ ψ_coord.2 ?_
        change (if h : i ≤ γ then w ⟨i, h⟩ else 0) = if h : i ≤ γ then z ⟨i, h⟩ else 0
        rw [dite_eq_right hi, dite_eq_right hi]
    · exact Eventually.of_forall fun w ↦ ψ_left.2 fun _ ↦ rfl
    · exact Eventually.of_forall fun w ↦ ψ_right.2 fun _ ↦ rfl
  obtain ⟨z, -, k, hk, hz⟩ := (isCompact_univ (X := Iic γ → ZMod 2)).isSeqCompact
    (x := fun n i ↦ (y n).val i.val) fun _ ↦ mem_univ _
  refine ⟨_, ⟨ext z, rfl⟩, k, hk, ((hext.tendsto z).comp hz).congr fun n ↦ ?_⟩
  refine Eq.trans ?_ (hy (k n))
  refine Prod.ext (Subtype.ext (funext fun i ↦ ?_)) rfl
  change (if h : i ≤ γ then (y (k n)).val i else 0) = (y (k n)).val i
  split_ifs with h
  · rfl
  · exact (hβ _ i ((hγ ⟨k n, rfl⟩).trans_lt (not_le.1 h))).symm

/-- There is an `ω`-narrow Hausdorff group that is not a PT-group. -/
public theorem op0234 : ¬ OmegaNarrowGroupIsPTGroup := by
  classical
  intro h
  have h' : IsPTGroup (Multiplicative G) := h _ (narrow ψ countable_ψ) t2G
  obtain ⟨-, -, M, _, _, φ, _, _, -, ⟨u, rfl, hu⟩, hφ, -, hd⟩ := h'
  obtain ⟨d, hd1, hd0, hds, hdt, hde⟩ := hd (fun g h ↦ |f g - f h|)
    (((continuous_f.comp continuous_fst).sub (continuous_f.comp continuous_snd)).abs)
    (fun x ↦ by simp) (fun x y ↦ abs_sub_comm _ _) (fun x y z ↦ abs_sub_le _ _ _)
  let i : E → M := fun B ↦ φ (Multiplicative.ofAdd (χ B, 0))
  have htb : TotallyBounded (φ '' range fun x : Sig ↦ (Multiplicative.ofAdd ((x, 0) : G))) :=
    (isSeqCompact.image hφ.continuous.seqContinuous).totallyBounded
  let 𝓤 : Ultrafilter E := Ultrafilter.of atTop
  have hU : (𝓤 : Filter E) ≤ atTop := Ultrafilter.of_le _
  have hCauchy : Cauchy ((𝓤.map i : Ultrafilter M) : Filter M) :=
    totallyBounded_iff_ultrafilter.1 htb _ (le_principal_iff.2 (Filter.mem_map.2
      (Filter.univ_mem' fun B ↦ ⟨_, ⟨χ B, rfl⟩, rfl⟩)))
  obtain ⟨q, hq⟩ := CompleteSpace.complete hCauchy
  have hq' : Tendsto i 𝓤 (𝓝 q) := hq
  have hQ : ∀ᶠ p : M × M in 𝓝 (q, 1), d q (p.1 * p.2) < 1 / 2 := by
    have h1 : Continuous fun p : M × M ↦ d q (p.1 * p.2) :=
      hd1.comp (continuous_const.prodMk (continuous_fst.mul continuous_snd))
    refine h1.continuousAt.eventually_lt continuousAt_const ?_
    rw [mul_one, hd0]
    exact one_half_pos
  rw [nhds_prod_eq] at hQ
  obtain ⟨p₁, h1, p₂, h2, h12⟩ := eventually_prod_iff.1 hQ
  have h3 : ∀ᶠ g : G in 𝓝 0, p₂ (φ (Multiplicative.ofAdd g)) := by
    have := hφ.continuous.tendsto 1
    rw [map_one] at this
    exact this.eventually h2
  obtain ⟨T, hT, hTp⟩ := (hasBasis ψ 0).mem_iff.1 h3
  obtain ⟨F, hF1, hF2⟩ : ∃ F : E, (∀ ξ, .inr (.inl ξ) ∈ T → ξ ∈ F) ∧
      ∀ F', .inr (.inr F') ∈ T → F'.card ≠ F.card := by
    have ha : {ξ : OmegaOne | .inr (.inl ξ) ∈ T}.Finite :=
      hT.preimage (Sum.inr_injective.comp Sum.inl_injective).injOn
    have hb : {F' : E | .inr (.inr F') ∈ T}.Finite :=
      hT.preimage (Sum.inr_injective.comp Sum.inr_injective).injOn
    obtain ⟨m, hm⟩ := (hb.image Finset.card).bddAbove
    obtain ⟨F, hF, hc⟩ := Infinite.exists_superset_card_eq ha.toFinset
      (max ha.toFinset.card (m + 1)) (le_max_left _ _)
    refine ⟨F, fun ξ hξ ↦ hF (ha.mem_toFinset.2 hξ), fun F' hF' h ↦ ?_⟩
    have h5 : F'.card ≤ m := hm ⟨F', hF', rfl⟩
    have h6 := le_max_right ha.toFinset.card (m + 1)
    omega
  have h4 : p₂ (φ (Multiplicative.ofAdd ((0, Finsupp.single F 1) : G))) := by
    refine hTp (mem_iInter₂.2 fun j hj ↦ ?_)
    rcases j with i | ξ | F'
    · exact ψ_coord.2 rfl
    · refine ψ_left.2 fun F' ↦ ?_
      change c ξ F' (Finsupp.single F 1) = c ξ F' 0
      rw [c_single, map_zero, ite_eq_right fun h ↦ h.2.1 (hF1 ξ hj)]
    · refine ψ_right.2 fun ξ ↦ ?_
      change c ξ F' (Finsupp.single F 1) = c ξ F' 0
      rw [c_single, map_zero, ite_eq_right fun h ↦ hF2 F' hj h.2.2.1]
  have h5 : p₂ 1 := h2.self_of_nhds
  obtain ⟨B, hB, hFB⟩ := ((hq'.eventually h1).and (hU (mem_atTop F))).exists
  have h6 := h12 hB h5
  have h7 := h12 hB h4
  rw [mul_one] at h6
  have h8 : i B * φ (Multiplicative.ofAdd ((0, Finsupp.single F 1) : G)) =
      φ (Multiplicative.ofAdd ((χ B, Finsupp.single F 1) : G)) := by
    rw [← map_mul]
    refine congrArg φ ?_
    exact congrArg Multiplicative.ofAdd (Prod.ext (add_zero (χ B)) (zero_add _))
  rw [h8] at h7
  have h9 := hdt (i B) q (φ (Multiplicative.ofAdd ((χ B, Finsupp.single F 1) : G)))
  rw [hds (i B) q] at h9
  have h10 : d (i B) (φ (Multiplicative.ofAdd ((χ B, Finsupp.single F 1) : G))) = 1 := by
    refine (hde _ _).trans ?_
    change |f (χ B, 0) - f (χ B, Finsupp.single F 1)| = 1
    rw [f_zero, f_one hFB]
    norm_num
  linarith

end TopologyByExample.OpenProblems.Resolved.NarrowNotPT
