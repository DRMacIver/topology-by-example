/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.DiamondStar
import all TopologyByExample.Theorems.Subspaces.DiamondStar
import TopologyByExample.Theorems.SparseTwin059

/-!
# Diamond-star and countably many point-countable covers

Given a decreasing sequence of closed sets with empty intersection, control
the initial segments of the nth cover only on the nth closed set. This keeps
the groups of representatives locally finite across all the covers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Order Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.Subspaces.LocalBase

open OrdinalCombinatorics LindelofPieces

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {Y : Type*} [TopologicalSpace Y] {F : ℕ → Set Y}

private theorem shrinks_union {S T : Set Y} (hs : Shrinks F S) (ht : Shrinks F T) :
    Shrinks F (S ∪ T) := by
  obtain ⟨K, hk, hkF, hsk⟩ := hs
  obtain ⟨L, hl, hlF, htl⟩ := ht
  refine ⟨fun n ↦ K n ∪ L n, fun n ↦ (hk n).union (hl n),
    fun n ↦ union_subset (hkF n) (hlF n), union_subset ?_ ?_⟩
  · exact hsk.trans (iUnion_mono fun _ ↦ subset_union_left)
  · exact htl.trans (iUnion_mono fun _ ↦ subset_union_right)

private theorem starts_at_univ (hc : ∀ n, IsClosed (F n))
    (ha : Antitone F) (he : ⋂ n, F n = ∅) :
    ∃ Q : ℕ → Set Y, (∀ n, F n ⊆ Q n) ∧ (∀ n, IsClosed (Q n)) ∧ Antitone Q ∧
      (⋂ n, Q n) = ∅ ∧ Q 0 = univ := by
  let Q (n : ℕ) := if n = 0 then univ else F n
  have hq (n) : F n ⊆ Q n := by
    unfold Q
    split
    · exact subset_univ _
    · exact Subset.refl _
  have hqc (n) : IsClosed (Q n) := by
    unfold Q
    split
    · exact isClosed_univ
    · exact hc _
  have hqa : Antitone Q := by
    intro m n hmn
    by_cases hm : m = 0
    · rw [hm, show Q 0 = univ from ite_eq_left rfl]
      exact subset_univ _
    have hn : n ≠ 0 := Nat.ne_of_gt (lt_of_lt_of_le (Nat.pos_of_ne_zero hm) hmn)
    simpa only [Q, ite_eq_right hm, ite_eq_right hn] using ha hmn
  have hqe : ⋂ n, Q n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ notMem_empty x (he.subset ?_)
    refine mem_iInter.mpr fun n ↦ ha (Nat.le_succ n) ?_
    simpa only [Q, ite_eq_right (Nat.succ_ne_zero n)] using mem_iInter.mp hx (n + 1)
  exact ⟨Q, hq, hqc, hqa, hqe, ite_eq_left rfl⟩

private theorem paracompact_of_shrinks [T4Space Y]
    (h : ∀ F : ℕ → Set Y, (∀ n, IsClosed (F n)) → Antitone F → ⋂ n, F n = ∅ →
      F 0 = univ → Shrinks F univ) : CountablyParacompactSpace Y := by
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hc ha he
  obtain ⟨Q, hq, hqc, hqa, hqe, hzero⟩ := starts_at_univ hc ha he
  obtain ⟨K, hk, hsub, hcov⟩ := h Q hqc hqa hqe hzero
  choose G hg hG hmiss using fun n ↦ normal_exists_closure_subset (hc n)
    (hk n).isOpen_compl (show F n ⊆ (K n)ᶜ from fun _ hy hx ↦ hsub n hx (hq n hy))
  refine ⟨G, hg, hG, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov (mem_univ x))
  exact hmiss n (mem_iInter.mp hx n) hn

/-- A point-countable base makes closures of countable sets Lindelöf. -/
public theorem isLindelof_closure_of_pointCountableBasis {A : Set (Set Y)}
    (hb : IsTopologicalBasis A)
    (hp : ∀ x, {V ∈ A | x ∈ V}.Countable) {S : Set Y} (hs : S.Countable) :
    IsLindelof (closure S) := by
  apply isLindelof_iff_countable_subcover.mpr
  intro ι U ho hcov
  let T := {V ∈ A | (V ∩ S).Nonempty ∧ ∃ i, V ⊆ U i}
  have ht : T.Countable := by
    apply (hs.biUnion fun x _ ↦ hp x).mono
    rintro V ⟨hV, ⟨x, hx, hxs⟩, -⟩
    exact mem_iUnion₂.mpr ⟨x, hxs, hV, hx⟩
  let p (V : T) := V.property.2.2.choose
  have := ht.to_subtype
  refine ⟨range p, countable_range _, fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨V, hv, hxv, hsub⟩ := hb.isOpen_iff.mp (ho i) x hi
  let v : T := ⟨V, hv, mem_closure_iff.mp hx V (hb.isOpen hv) hxv, i, hsub⟩
  exact mem_iUnion₂.mpr ⟨_, mem_range_self v, v.property.2.2.choose_spec hxv⟩

-- Index the members of a point-countable open family by the nonempty
-- basic open sets they contain and a natural number.
private theorem indexed_open {B : Ω → Set Y} (hb : IsTopologicalBasis (range B))
    {A : Set (Set Y)} (ho : ∀ V ∈ A, IsOpen V) (hp : ∀ x, {V ∈ A | x ∈ V}.Countable) :
    ∃ U : Ω → Set Y, range U = insert ∅ A := by
  let T (i) := insert (∅ : Set Y) {V ∈ A | (B i).Nonempty ∧ B i ⊆ V}
  have ht (i) : (T i).Countable := by
    refine Set.Countable.insert ∅ (s := {V ∈ A | (B i).Nonempty ∧ B i ⊆ V}) ?_
    rcases (B i).eq_empty_or_nonempty with h | ⟨x, hx⟩
    · refine countable_empty.mono ?_
      exact fun _ hv ↦ (hv.2.1.ne_empty h).elim
    · refine (hp x).mono ?_
      exact fun _ hv ↦ ⟨hv.1, hv.2.2 hx⟩
  choose u hu using fun i ↦ (ht i).exists_eq_range ⟨∅, .inl rfl⟩
  have hΩ : ℵ₀ ≤ #Ω := by
    simpa only [RudinDowker.cardinal_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_le_aleph 1
  obtain ⟨e⟩ : Nonempty (Ω ≃ Ω × ℕ) := Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.mul_aleph0_eq hΩ])
  refine ⟨fun j ↦ u (e j).1 (e j).2, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨j, rfl⟩
    have h : u (e j).1 (e j).2 ∈ T (e j).1 := (hu _).symm.subset (mem_range_self _)
    exact h.imp_right fun h' ↦ h'.1
  · intro V hv
    have ex : ∃ i, V ∈ T i := by
      rcases V.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
      · exact ⟨Classical.arbitrary Ω, .inl rfl⟩
      have hV : V ∈ A := hv.resolve_left (ne_empty_iff_nonempty.mpr ⟨x, hx⟩)
      obtain ⟨_, ⟨i, rfl⟩, hi, his⟩ := hb.isOpen_iff.mp (ho _ hV) x hx
      exact ⟨i, .inr ⟨hV, ⟨x, hi⟩, his⟩⟩
    obtain ⟨i, hi⟩ := ex
    obtain ⟨n, hn⟩ := (hu i).subset hi
    obtain ⟨j, hj⟩ := e.surjective (i, n)
    exact ⟨j, by simpa only [hj] using hn⟩

variable {U : ℕ → Ω → Set Y}

-- Each open set of a given cover meets at most one group of representatives
-- chosen for that cover along the club.
private theorem locallyFinite_rows (hc : ∀ n, IsClosed (F n))
    (ha : Antitone F) (he : ⋂ n, F n = ∅)
    (ho : ∀ n i, IsOpen (U n i)) (hcov : ∀ n y, ∃ i, y ∈ U n i)
    (hp : ∀ n y, {V ∈ range (U n) | y ∈ V}.Countable)
    (R : Ω → Set Y) (hr : ∀ a, (R a).Countable)
    (hm : ∀ a, ∀ y ∈ R a, ∃ n, y ∈ F n \ initial (U n) a) :
    ∃ C : Set Ω, IsClub C ∧ LocallyFinite (fun a : C ↦ R a) := by
  classical
  let L (a) := ⋃ n, ⋃ y ∈ R a, Function.invFun (U n) '' {V ∈ range (U n) | y ∈ V}
  have hL (a) : (L a).Countable := countable_iUnion fun n ↦
    (hr a).biUnion fun y _ ↦ (hp n y).image _
  let C := {a : Ω | ∀ b < a, L b ⊆ Iio a}
  refine ⟨C, club_of_bounds L hL, fun x ↦ ?_⟩
  obtain ⟨m, hx⟩ : ∃ m, x ∉ F m :=
    not_forall.mp fun h ↦ notMem_empty x (he.subset (mem_iInter.mpr h))
  choose i hi using fun n ↦ hcov n x
  let T (n) := {a : C | ∃ y ∈ R a, y ∈ U n (i n) ∧ y ∉ initial (U n) a}
  have aux (n) {a b : C} (h₁ : a ∈ T n) (h₂ : b ∈ T n) : ¬a < b := by
    intro hab
    obtain ⟨y, hy, hyi, -⟩ := h₁
    obtain ⟨z, -, hzi, hz⟩ := h₂
    let j := Function.invFun (U n) (U n (i n))
    have hj : j ∈ L a := mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr
      ⟨y, hy, mem_image_of_mem _ ⟨mem_range_self _, hyi⟩⟩⟩
    have eq : U n j = U n (i n) := Function.invFun_eq ⟨i n, rfl⟩
    exact hz (mem_iUnion₂.mpr ⟨j, b.property a hab hj, eq.symm ▸ hzi⟩)
  have hf (n) : (T n).Finite := Set.Subsingleton.finite fun a h₁ b h₂ ↦
    le_antisymm (not_lt.mp (aux n h₂ h₁)) (not_lt.mp (aux n h₁ h₂))
  refine ⟨(F m)ᶜ ∩ ⋂ n ∈ Iio m, U n (i n),
    ((hc m).isOpen_compl.inter ((finite_Iio m).isOpen_biInter fun n _ ↦ ho n _)).mem_nhds
      ⟨hx, mem_iInter₂.mpr fun n _ ↦ hi n⟩, ?_⟩
  apply ((finite_Iio m).biUnion fun n _ ↦ hf n).subset
  rintro a ⟨y, hy, hym, hyi⟩
  obtain ⟨n, hyn, hmiss⟩ := hm a y hy
  have hnm : n < m := lt_of_not_ge fun h ↦ hym (ha h hyn)
  exact mem_iUnion₂.mpr ⟨n, hnm, y, hy, mem_iInter₂.mp hyi n hnm, hmiss⟩

private def portion (B : Ω → Set Y) (W : Set Y) (a : Ω) :=
  ⋃ i ∈ {j | B j ⊆ W} ∩ Iio a, B i

private def earlier (C : Set Ω) (B : Ω → Set Y) (W : Set Y) (a : Ω) :=
  ⋃ b ∈ C ∩ Iio a, portion B W b

private theorem block_ends {C : Set Ω} (hC : IsClub C) :
    ∃ q : Ω → Ω, (∀ i, q i ∈ C) ∧ (∀ i, i < q i) ∧
      ∀ i a, a ∈ C → i < a → q i ≤ a := by
  let T (i : Ω) := {a ∈ C | i < a}
  have ht (i) : (T i).Nonempty := by
    obtain ⟨j, hj⟩ := exists_gt i
    obtain ⟨a, ha, hja⟩ := hC.isCofinal j
    exact ⟨a, ha, hj.trans_le hja⟩
  exact ⟨fun i ↦ wellFounded_lt.min (T i) (ht i),
    fun i ↦ (wellFounded_lt.min_mem _ (ht i)).1,
    fun i ↦ (wellFounded_lt.min_mem _ (ht i)).2,
    fun i a ha hia ↦ le_of_not_gt (wellFounded_lt.not_lt_min (T i) ⟨ha, hia⟩)⟩

-- Even at a limit of cuts, the preceding union is itself a single cut.
private theorem earlier_cut {C : Set Ω} (hC : IsClub C) {B V : Ω → Set Y}
    {W S : Set Y} (h : ∀ a ∈ C, closure (portion B W a) ∩ S ⊆ initial V a) (a : Ω) :
    closure (earlier C B W a) ∩ S ⊆ ⋃ b ∈ C ∩ Iio a, initial V b := by
  let T := C ∩ Iio a
  rcases T.eq_empty_or_nonempty with ht | ht
  · have hem : earlier C B W a = ∅ := by
      refine eq_empty_of_forall_notMem fun x hx ↦ ?_
      obtain ⟨b, hb, -⟩ := mem_iUnion₂.mp hx
      exact notMem_empty b (ht.subset hb)
    rw [hem, closure_empty, empty_inter]
    exact empty_subset _
  have hb : (upperBounds T).Nonempty := ⟨a, fun _ h ↦ le_of_lt h.2⟩
  let d := wellFounded_lt.min (upperBounds T) hb
  have hd : IsLUB T d :=
    ⟨wellFounded_lt.min_mem _ hb, fun _ hy ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ hy)⟩
  have hsub : earlier C B W a ⊆ portion B W d := by
    refine iUnion₂_subset fun b hb ↦ iUnion₂_subset fun i hi ↦ ?_
    exact subset_iUnion₂_of_subset i ⟨hi.1, (show i < b from hi.2).trans_le (hd.1 hb)⟩
      (Subset.refl _)
  refine (inter_subset_inter_left S (closure_mono hsub)).trans
    ((h d (hC.isLUB_mem inter_subset_left ht hd)).trans ?_)
  refine iUnion₂_subset fun i hid ↦ ?_
  obtain ⟨b, hb, hib, -⟩ := hd.exists_between hid
  exact subset_iUnion₂_of_subset b hb (subset_iUnion₂_of_subset i hib (Subset.refl _))

private theorem cuts [T4Space Y] (hd : DiamondStar)
    (hc : ∀ n, IsClosed (F n)) (ha : Antitone F) (he : ⋂ n, F n = ∅)
    (hL : ∀ S : Set Y, S.Countable → IsLindelof (closure S))
    (B : Ω → Set Y) (ho : ∀ n i, IsOpen (U n i)) (hcov : ∀ n y, ∃ i, y ∈ U n i)
    (hp : ∀ n y, {V ∈ range (U n) | y ∈ V}.Countable) :
    ∃ H W : Set Y, IsClosed H ∧ Shrinks F Hᶜ ∧ IsOpen W ∧ H ⊆ W ∧
      ∃ C : Set Ω, IsClub C ∧ ∀ a ∈ C, ∀ n,
        closure (portion B W a) ∩ F n ⊆ initial (U n) a := by
  classical
  obtain ⟨G, hg, guess⟩ := hd
  let bad (a : Ω) (P : Set Ω) :=
    {y ∈ closure (⋃ i ∈ P, B i) | ∃ n, y ∈ F n \ initial (U n) a}
  let T (a) := {P ∈ G a | (bad a P).Nonempty}
  let p (a) (P : T a) := P.property.2.choose
  let R (a) := range (p a)
  have hr (a) : (R a).Countable := by
    have := ((hg a).mono (show T a ⊆ G a from fun _ h ↦ h.1)).to_subtype
    exact countable_range _
  have hR (a) : ∀ y ∈ R a, ∃ n, y ∈ F n \ initial (U n) a := by
    rintro _ ⟨P, rfl⟩
    exact P.property.2.choose_spec.2
  obtain ⟨C, hC, hf⟩ := locallyFinite_rows hc ha he ho hcov hp R hr hR
  let D := ⋃ a : C, closure (R a)
  have hD : IsClosed D := hf.closure.isClosed_iUnion fun _ ↦ isClosed_closure
  obtain ⟨K, hk, hsub, hDK⟩ := shrinks_pieces hc ha he hf.closure
    (fun _ ↦ isClosed_closure) (fun a ↦ hL _ (hr a))
  choose V hv hV ht using fun n ↦
    normal_exists_closure_subset (hk n) (hc n).isOpen_compl (hsub n)
  let H := (⋃ n, V n)ᶜ
  have hH : IsClosed H := (isOpen_iUnion hv).isClosed_compl
  have hdH : H ⊆ Dᶜ := compl_subset_compl.mpr (hDK.trans (iUnion_mono hV))
  obtain ⟨W, hw, hs, hwD⟩ := normal_exists_closure_subset hH hD.isOpen_compl hdH
  obtain ⟨E, hE, hguess⟩ := guess {i | B i ⊆ W}
  have hsh : Shrinks F Hᶜ := by
    refine ⟨fun n ↦ closure (V n), fun _ ↦ isClosed_closure, ht, ?_⟩
    rw [show Hᶜ = ⋃ n, V n from compl_compl _]
    exact iUnion_mono fun _ ↦ subset_closure
  refine ⟨H, W, hH, hsh, hw, hs, C ∩ E, hC.inter uncountable_cof hE,
    fun a h n x hx ↦ ?_⟩
  by_contra hmiss
  let P : T a := ⟨_, hguess a h.2, x, hx.1, n, hx.2, hmiss⟩
  have hW : p a P ∈ closure W :=
    closure_mono (iUnion₂_subset fun i hi ↦ hi.1) P.property.2.choose_spec.1
  exact hwD hW (mem_iUnion.mpr ⟨⟨a, h.1⟩, subset_closure (mem_range_self P)⟩)

end TopologyByExample.Subspaces.LocalBase
