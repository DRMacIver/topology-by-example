/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Theorems.SubOstaszewski.Space
public import TopologyByExample.Theorems.SubOstaszewski.TreeStage
import TopologyByExample.Theorems.SubOstaszewski.System

/-!
# A Souslin tree gives a sub-Ostaszewski space

The points of the space are the nodes of a normal binary Souslin tree, listed level by level. By
`TopologyByExample.Theorems.SubOstaszewski.TreeStage` they carry a system of neighbourhoods in which
each node of limit level is a limit of its predecessors, and in which all later points are limits of
the nodes of a limit level above a given node. An uncountable set of nodes is dense above some node
`v`. By the countable chain condition there is a limit level such that the set has members cofinally
below all nodes of the level above `v`. So its closure contains these nodes, and hence all later
points.

That a Souslin tree gives such a space is due to M. Dahroug, whose construction is not published and
is reported by A. Dow and by A. Rinot and R. Shalev.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order Topology Filter

namespace TopologyByExample.SuslinLine.BinarySouslinTree

open NeighbourhoodSystem

variable (T : BinarySouslinTree)

private theorem eq_of_prefix {s t : T.Node} (h : T.Prefix s t) (hl : T.height s = T.height t) :
    s = t := by
  refine Subtype.ext (funext fun a ↦ ?_)
  rcases lt_or_ge a (T.height s) with ha | ha
  · exact h.2 a ha
  · exact (T.zero s a ha).trans (T.zero t a (hl ▸ ha)).symm

private theorem prefix_of_le {s t v : T.Node} (h : T.Prefix s v) (h' : T.Prefix t v)
    (hl : T.height s ≤ T.height t) : T.Prefix s t :=
  ⟨hl, fun a ha ↦ (h.2 a ha).trans (h'.2 a (ha.trans_le hl)).symm⟩

/-- The levels are countable. -/
theorem countable_level (a : OmegaOne) : {t : T.Node | T.height t = a}.Countable :=
  T.antichains _ fun _ hs _ ht hne h ↦ hne (T.eq_of_prefix h (Eq.trans hs (Eq.symm ht)))

private theorem exists_level (a : OmegaOne) : ∃ t : T.Node, T.height t = a := by
  obtain ⟨t⟩ := T.nonempty.to_subtype
  rcases le_total (T.height t) a with h | h
  · obtain ⟨s, hs, -⟩ := T.normal t a h
    exact ⟨s, hs⟩
  · obtain ⟨s, hs, -⟩ := T.initial t a h
    exact ⟨s, hs⟩

/-- A numbering of each level. -/
noncomputable def number (t : T.Node) : ℕ :=
  (countable_iff_exists_injOn.mp (T.countable_level (T.height t))).choose t

private theorem number_injOn (a : OmegaOne) :
    InjOn T.number {t : T.Node | T.height t = a} := by
  rintro s hs t ht h
  obtain rfl : T.height s = a := hs
  have ht : T.height t = T.height s := ht
  have hn : T.number t =
      (countable_iff_exists_injOn.mp (T.countable_level (T.height s))).choose t := by
    have h {a b : OmegaOne} (hab : a = b) :
        (countable_iff_exists_injOn.mp (T.countable_level a)).choose =
          (countable_iff_exists_injOn.mp (T.countable_level b)).choose := by
      subst hab
      rfl
    exact congrFun (h ht) t
  exact (countable_iff_exists_injOn.mp (T.countable_level (T.height s))).choose_spec rfl ht
    (h.trans hn)

/-- The nodes, to be listed level by level. -/
@[expose] def Listed : Type := T.Node

/-- The place of a node in the list. -/
noncomputable def place (t : T.Listed) : OmegaOne ×ₗ ℕ := toLex (T.height t, T.number t)

/-- Different nodes have different places. -/
theorem place_injective : Function.Injective T.place := fun s t h ↦ by
  have h : (T.height s, T.number s) = (T.height t, T.number t) := toLex.injective h
  obtain ⟨h₁, h₂⟩ := Prod.ext_iff.mp h
  exact T.number_injOn (T.height t) h₁ rfl h₂

/-- The nodes are listed level by level. -/
noncomputable instance : LinearOrder T.Listed := LinearOrder.lift' T.place T.place_injective

private theorem listed_lt {s t : T.Listed} :
    s < t ↔ T.height s < T.height t ∨ T.height s = T.height t ∧ T.number s < T.number t :=
  Prod.Lex.toLex_lt_toLex (x := (T.height s, T.number s)) (y := (T.height t, T.number t))

instance : WellFoundedLT T.Listed :=
  InvImage.wf T.place wellFounded_lt

private theorem height_le {s t : T.Listed} (h : s ≤ t) : T.height s ≤ T.height t := by
  rcases h.lt_or_eq with h | rfl
  · exact ((T.listed_lt).mp h).elim le_of_lt fun h ↦ h.1.le
  · exact le_rfl

private theorem infinite_cone {a : OmegaOne} (ha : IsSuccLimit a) {t : T.Node}
    (ht : T.height t < a) : {s : T.Node | T.height s = a ∧ T.Prefix t s}.Infinite := by
  -- the leftmost branch above `t`
  let u : ℕ → T.Node := fun k ↦ T.left^[k] t
  have hu (k : ℕ) : u (k + 1) = T.left (u k) := Function.iterate_succ_apply' _ _ _
  have hua (k : ℕ) : T.height (u k) < a := by
    induction k with
    | zero => exact ht
    | succ k ih => exact hu k ▸ T.height_left (u k) ▸ ha.succ_lt ih
  have hup {k m : ℕ} (h : k ≤ m) : T.Prefix (u k) (u m) := by
    induction m, h using Nat.le_induction with
    | base => exact T.prefix_refl _
    | succ m _ ih => exact T.prefix_trans ih (hu m ▸ T.prefix_left _)
  have hz (k : ℕ) : ∃ z, T.height z = a ∧ T.Prefix (T.right (u k)) z :=
    T.normal _ _ (T.height_right (u k) ▸ ha.succ_lt (hua k)).le
  choose z hza hz using hz
  have hne {k m : ℕ} (h : k < m) : z k ≠ z m := fun he ↦ by
    have h₁ : (z k).val (T.height (u k)) = 1 :=
      ((hz k).2 _ (T.height_right (u k) ▸ lt_succ _)).symm.trans (T.right_value _)
    have hl : T.Prefix (T.left (u k)) (z m) :=
      hu k ▸ T.prefix_trans (hup h) (T.prefix_trans (T.prefix_right _) (hz m))
    have h₂ : (z m).val (T.height (u k)) = -1 :=
      (hl.2 _ (T.height_left (u k) ▸ lt_succ _)).symm.trans (T.left_value _)
    rw [he, h₂] at h₁
    norm_num at h₁
  refine infinite_of_injective_forall_mem (f := z) (fun k m h ↦ ?_) fun k ↦
    ⟨hza k, T.prefix_trans (hup (Nat.zero_le k)) (T.prefix_trans (T.prefix_right _) (hz k))⟩
  rcases lt_trichotomy k m with h' | h' | h'
  exacts [(hne h' h).elim, h', (hne h' h.symm).elim]

/-- The listed nodes satisfy the requirements of the construction. -/
theorem isLevelTree :
    IsLevelTree (X := T.Listed) (fun s t ↦ T.Prefix s t) (fun t ↦ T.height t) where
  refl s := T.prefix_refl s
  trans h h' := T.prefix_trans h h'
  lev_le h := h.1
  lin h h' hl := T.prefix_of_le h h' hl
  eq_of_lev h hl := T.eq_of_prefix h hl
  exists_pred t a ha := T.initial t a ha
  lt_of_lev h := T.listed_lt.mpr (Or.inl h)
  countable_Iio t := by
    refine ((OmegaOne.countable_Iic (T.height t)).biUnion
      fun a _ ↦ T.countable_level a).mono fun s hs ↦ ?_
    exact mem_iUnion₂.mpr ⟨T.height s, T.height_le (mem_Iio.mp hs).le, rfl⟩
  finite_le t := by
    refine Finite.of_finite_image ((finite_Iic (T.number t)).subset ?_)
      ((T.number_injOn (T.height t)).mono fun s hs ↦ hs.1)
    rintro _ ⟨s, ⟨hs, hst⟩, rfl⟩
    rcases hst.lt_or_eq with h | rfl
    · exact ((T.listed_lt.mp h).resolve_left hs.not_lt).2.le
    · exact mem_Iic.mpr le_rfl
  infinite_cone ha _ ht := T.infinite_cone ha ht
  eq_of_limit {s t} hs h hp := by
    refine T.eq_of_prefix ⟨h.le, fun a ha ↦ ?_⟩ h
    obtain ⟨v, hv, hvs⟩ := T.initial s (succ a) (hs.succ_lt ha).le
    have hav : a < T.height v := hv ▸ lt_succ a
    exact (hvs.2 a hav).symm.trans ((hp v hvs (hv ▸ hs.succ_lt ha)).2 a hav)
  exists_lev a := T.exists_level a

/-- A set of nodes which contains an extension of each node of `B`, and all extensions of its
members, contains all high nodes of `B`. -/
private theorem exists_forall_mem_of_dense {B D : Set T.Node}
    (hD : ∀ s ∈ D, ∀ t, T.Prefix s t → t ∈ D) (hB : ∀ s ∈ B, ∃ t ∈ D, T.Prefix s t) :
    ∃ a, ∀ s ∈ B, a ≤ T.height s → s ∈ D := by
  obtain ⟨A, hA⟩ := zorn_subset {A : Set T.Node | A ⊆ D ∧
      ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ T.Prefix s t} fun C hC hch ↦
    ⟨⋃₀ C, ⟨sUnion_subset fun A hA ↦ (hC hA).1, by
      rintro s ⟨A, hA, hs⟩ t ⟨A', hA', ht⟩ hne
      rcases hch.total hA hA' with h | h
      · exact (hC hA').2 s (h hs) t ht hne
      · exact (hC hA).2 s hs t (h ht) hne⟩, fun A hA ↦ subset_sUnion_of_mem hA⟩
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ((T.antichains A hA.prop.2).image T.height)
  refine ⟨succ b, fun s hs hbs ↦ ?_⟩
  have hlt {x : T.Node} (hx : x ∈ A) : T.height x < T.height s :=
    (lt_succ_of_le (hb (mem_image_of_mem _ hx))).trans_le hbs
  obtain ⟨t, ht, hst⟩ := hB s hs
  obtain ⟨x, hx, h⟩ : ∃ x ∈ A, T.Prefix x t ∨ T.Prefix t x := by
    by_contra! hno
    have hmem : t ∈ A := hA.le_of_ge (y := insert t A) ⟨insert_subset ht hA.prop.1, by
      rintro x (rfl | hx) y (rfl | hy) hne
      · exact (hne rfl).elim
      · exact (hno y hy).2
      · exact (hno x hx).1
      · exact hA.prop.2 x hx y hy hne⟩ (subset_insert _ _) (mem_insert _ _)
    exact (hno t hmem).1 (T.prefix_refl t)
  rcases h with h | h
  · exact hD x (hA.prop.1 hx) s (T.prefix_of_le h hst (hlt hx).le)
  · exact ((hlt hx).not_ge (hst.1.trans h.1)).elim

/-- An uncountable set of nodes is dense above some node. -/
private theorem exists_dense_above {Y : Set T.Node} (hY : ¬ Y.Countable) :
    ∃ v, ∀ s, T.Prefix v s → ∃ y ∈ Y, T.Prefix s y := by
  by_contra! hno
  obtain ⟨a, ha⟩ := T.exists_forall_mem_of_dense (B := univ)
    (D := {s | ∀ y ∈ Y, ¬ T.Prefix s y}) (fun s hs t hst y hy h ↦ hs y hy (T.prefix_trans hst h))
    fun s _ ↦ by
      obtain ⟨t, hst, ht⟩ := hno s
      exact ⟨t, ht, hst⟩
  refine hY (((OmegaOne.countable_Iio a).biUnion fun b _ ↦ T.countable_level b).mono fun y hy ↦ ?_)
  refine mem_iUnion₂.mpr ⟨T.height y, mem_Iio.mpr (not_le.mp fun h ↦ ?_), rfl⟩
  exact ha y (mem_univ _) h y hy (T.prefix_refl y)

/-- An uncountable set of nodes has members cofinally below all nodes of some limit level above a
given node. -/
private theorem exists_limit_level {Y : Set T.Node} (hY : ¬ Y.Countable) :
    ∃ v a, IsSuccLimit a ∧ T.height v < a ∧ ∀ s, T.height s = a → T.Prefix v s →
      ∀ e < a, ∃ y ∈ Y, T.Prefix y s ∧ e ≤ T.height y := by
  obtain ⟨v, hv⟩ := T.exists_dense_above hY
  have h (e : OmegaOne) : ∃ g, ∀ s, T.Prefix v s → g ≤ T.height s →
      ∃ y ∈ Y, T.Prefix y s ∧ e ≤ T.height y := by
    refine T.exists_forall_mem_of_dense (B := {s | T.Prefix v s})
      (D := {s | ∃ y ∈ Y, T.Prefix y s ∧ e ≤ T.height y}) ?_ fun s hs ↦ ?_
    · rintro s ⟨y, hy, hys, he⟩ t hst
      exact ⟨y, hy, T.prefix_trans hys hst, he⟩
    · obtain ⟨t, ht, hst⟩ := T.normal s (max e (T.height s)) (le_max_right _ _)
      obtain ⟨y, hy, hty⟩ := hv t (T.prefix_trans hs hst)
      exact ⟨y, ⟨y, hy, T.prefix_refl y, (le_max_left _ _).trans (ht ▸ hty.1)⟩,
        T.prefix_trans hst hty⟩
  choose g hg using h
  let e : ℕ → OmegaOne := fun n ↦ n.rec (succ (T.height v)) fun _ e ↦ max (succ e) (g e)
  have he (n : ℕ) : e (n + 1) = max (succ (e n)) (g (e n)) := rfl
  have hne : {a | ∀ n, e n ≤ a}.Nonempty := by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range e)
    exact ⟨b, fun n ↦ hb (mem_range_self n)⟩
  let a := wellFounded_lt.min _ hne
  have ha : ∀ n, e n ≤ a := wellFounded_lt.min_mem _ hne
  have hlt (n : ℕ) : e n < a :=
    (lt_succ (e n)).trans_le ((le_max_left _ _).trans (he n ▸ ha (n + 1)))
  have hex {b : OmegaOne} (hb : b < a) : ∃ n, b < e n := by
    by_contra! h
    exact wellFounded_lt.not_lt_min _ (show b ∈ {a | ∀ n, e n ≤ a} from h) hb
  refine ⟨v, a, ⟨fun hm ↦ hm.not_lt (hlt 0), fun b hb ↦ ?_⟩, (lt_succ _).trans (hlt 0),
    fun s hs hvs b hb ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hex hb.lt
    exact hb.2 hn (hlt n)
  · obtain ⟨n, hn⟩ := hex hb
    obtain ⟨y, hy, hys, hey⟩ := hg (e n) s hvs
      (hs ▸ (le_max_right _ _).trans (he n ▸ ha (n + 1)))
    exact ⟨y, hy, hys, hn.le.trans hey⟩

/-- There are uncountably many nodes. -/
theorem uncountable_listed : Uncountable T.Listed := by
  rw [← not_countable_iff]
  intro h
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range fun t : T.Listed ↦ T.height t)
  obtain ⟨t, ht⟩ := T.exists_level (succ b)
  exact (lt_succ b).not_ge (ht ▸ hb (mem_range_self (f := fun t : T.Listed ↦ T.height t) t))

/-- A system on the nodes which satisfies the requirements of the construction is dense. -/
theorem isDenseSystem {E : T.Listed → Set T.Listed} {N : T.Listed → ℕ → Set T.Listed}
    (hN : IsSystem N) (hS : ∀ d, IsTreeStage (fun s t : T.Listed ↦ T.Prefix s t)
      (fun t ↦ T.height t) E N d (N d)) :
    IsDenseSystem N := by
  refine ⟨hN, fun Y hY ↦ ?_⟩
  obtain ⟨v, a, ha, hv, hY⟩ := T.exists_limit_level hY
  exact T.isLevelTree.exists_forall_inter_nonempty hN hS ha hv hY

/-- If each countable set is in the list, then the space is countably compact. -/
theorem countablyCompactSpace {E : T.Listed → Set T.Listed} {N : T.Listed → ℕ → Set T.Listed}
    (hN : IsSystem N) (hS : ∀ d, IsTreeStage (fun s t : T.Listed ↦ T.Prefix s t)
      (fun t ↦ T.height t) E N d (N d)) (hE : ∀ D : Set T.Listed, D.Countable → ∃ z, E z = D) :
    @CountablyCompactSpace T.Listed (NeighbourhoodSystem.topology N hN) := by
  let _ := NeighbourhoodSystem.topology N hN
  have := hN.t2Space
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_infinite_subset_has_accPt]
  intro B _ hB
  let f := hB.natEmbedding
  let D : Set T.Listed := range fun n ↦ (f n : T.Listed)
  have hDB : D ⊆ B := range_subset_iff.mpr fun n ↦ (f n).property
  have hDi : D.Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp f.injective)
  obtain ⟨z, hz⟩ := hE D (countable_range _)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    (((countable_range fun n ↦ (f n : T.Listed)).insert z).image T.height)
  obtain ⟨d, hd⟩ := T.exists_level (succ b)
  have hlt {x : T.Listed} (hx : x ∈ insert z D) : x < d :=
    T.isLevelTree.lt_of_lev (hd ▸ lt_succ_of_le (hb (mem_image_of_mem _ hx)))
  have hacc (x : T.Listed) (hx : ∀ n, (N x n ∩ D).Infinite) : AccPt x (𝓟 B) := by
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨n, -, hn⟩ := (hN.hasBasis x).mem_iff.mp hU
    obtain ⟨y, hy, hyx⟩ := (hx n).exists_notMem_finite (finite_singleton x)
    exact ⟨y, ⟨hn hy.1, hDB hy.2⟩, hyx⟩
  rcases (hS d).acc (hd ▸ fun h ↦ h.isSuccPrelimit b (covBy_succ b)) (hlt (mem_insert _ _))
    (hz.symm ▸ hDi) (hz.symm ▸ fun x hx ↦ hlt (mem_insert_of_mem _ hx)) with ⟨x, -, hx⟩ | hx
  · exact ⟨x, mem_univ _, hacc x (hz ▸ hx)⟩
  · exact ⟨d, mem_univ _, hacc d (hz ▸ hx)⟩

private theorem mk_omegaOne : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
  rw [OmegaOne, Cardinal.mk_toType, Ordinal.card_omega]

/-- Under the continuum hypothesis the nodes list the countable sets of nodes. -/
theorem exists_list (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ E : T.Listed → Set T.Listed, ∀ D : Set T.Listed, D.Countable → ∃ z, E z = D := by
  have := T.uncountable_listed
  have hle : Cardinal.mk T.Listed ≤ Cardinal.continuum := by
    have h : Cardinal.mk T.Listed ≤ Cardinal.mk (OmegaOne × ℕ) :=
      Cardinal.mk_le_of_injective (f := fun t ↦ (T.height t, T.number t)) T.place_injective
    refine h.trans ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_omegaOne, ← hCH,
      Cardinal.mk_nat, Cardinal.continuum_mul_aleph0]
  have hS : Cardinal.mk {D : Set T.Listed // D.Countable} ≤ Cardinal.mk T.Listed := by
    let F (g : ℕ → Option T.Listed) : {D : Set T.Listed // D.Countable} :=
      ⟨{x | some x ∈ range g}, (countable_range g).preimage (Option.some_injective _)⟩
    refine (Cardinal.mk_le_of_surjective (f := F) ?_).trans ?_
    · rintro ⟨D, hD⟩
      obtain ⟨g, hg⟩ := ((hD.image some).insert none).exists_eq_range ⟨none, mem_insert _ _⟩
      refine ⟨g, Subtype.ext ?_⟩
      ext x
      simp [F, ← hg]
    · have hle' : Cardinal.mk (Option T.Listed) ≤ Cardinal.continuum := by
        rw [Cardinal.mk_option]
        exact (add_le_add hle Cardinal.one_le_aleph0).trans Cardinal.continuum_add_aleph0.le
      have h : Cardinal.mk (ℕ → Option T.Listed) ≤ Cardinal.continuum := by
        rw [← Cardinal.power_def, Cardinal.mk_nat, ← Cardinal.continuum_power_aleph0]
        exact Cardinal.power_le_power_right hle'
      refine h.trans ?_
      rw [hCH, ← Cardinal.succ_aleph0, Order.succ_le_iff]
      exact Cardinal.aleph0_lt_mk_iff.mpr this
  obtain ⟨g⟩ := Cardinal.le_def _ _ |>.mp hS
  classical
  exact ⟨fun z ↦ if h : ∃ D, g D = z then h.choose else ∅, fun D hD ↦ ⟨g ⟨D, hD⟩, by
    have h : ∃ D', g D' = g ⟨D, hD⟩ := ⟨_, rfl⟩
    simp only [dite_eq_left h]
    rw [g.injective h.choose_spec]⟩⟩

end TopologyByExample.SuslinLine.BinarySouslinTree

namespace TopologyByExample

/-- **A Souslin tree gives a sub-Ostaszewski space.** -/
theorem existsSubOstaszewskiSpace_of_binarySouslinTree (h : SuslinLine.ExistsBinarySouslinTree) :
    ExistsSubOstaszewskiSpace := by
  obtain ⟨T⟩ := h
  have := T.uncountable_listed
  obtain ⟨N, hN, hS⟩ := T.isLevelTree.exists_isSystem fun _ ↦ ∅
  exact ⟨T.Listed, NeighbourhoodSystem.topology N hN, inferInstance,
    (T.isDenseSystem hN hS).isSubOstaszewski T.isLevelTree.countable_Iio⟩

/-- **A Souslin tree and the continuum hypothesis give a countably compact sub-Ostaszewski
space.** -/
theorem existsCountablyCompactSubOstaszewskiSpace_of_binarySouslinTree
    (h : SuslinLine.ExistsBinarySouslinTree) (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ExistsCountablyCompactSubOstaszewskiSpace := by
  obtain ⟨T⟩ := h
  have := T.uncountable_listed
  obtain ⟨E, hE⟩ := T.exists_list hCH
  obtain ⟨N, hN, hS⟩ := T.isLevelTree.exists_isSystem E
  exact ⟨T.Listed, NeighbourhoodSystem.topology N hN, inferInstance,
    (T.isDenseSystem hN hS).isSubOstaszewski T.isLevelTree.countable_Iio,
    T.countablyCompactSpace hN hS hE⟩

end TopologyByExample
