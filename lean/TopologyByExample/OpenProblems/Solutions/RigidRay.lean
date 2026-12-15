/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.Spaces.OrderedRigidity
import TopologyByExample.Theorems.OmegaBounded
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.PSpaces
import Mathlib.Order.CompleteLatticeIntervals
import Mathlib.Topology.Order.Completion
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Topology.Order.IntermediateValue

/-!
# A rigid linear continuum with an omitted endpoint

Complete the project's ordered tree by Dedekind cuts and keep the open
ray below the root. Each original vertex retains its own uncountable
minimum cardinality of a set accumulating there. Every new cut is
approached by a countable set. Thus homeomorphisms fix the dense set
of original vertices.

To recognize the new cuts, bound the length of the words. A cut
approached on both sides by words of bounded length must be an old
vertex. Indeed, the order of children on the left is a well-order, and
on the right it is its reverse. On the appropriate side we can select
the first child subtree reaching across the cut. The bounded lengths
give that subtree a minimum and maximum, so it too must approach the
cut on both sides. Passing to that subtree reduces the length bound.

The omitted root cannot be approached by a countable set. Every
countable subset of the ray is therefore bounded above and has compact
closure, whereas the ray itself has no greatest element.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.RigidRay

open FrontierMined Spaces Spaces.OrderedTree Spaces.LotKey DedekindCut

noncomputable section

private abbrev C := DedekindCut X
private instance : TopologicalSpace C := Preorder.topology C
private instance : OrderTopology C := ⟨rfl⟩

private def f (x : List J) : C := principal (pt x)

private theorem inside {a b : C} (h : a < b) : ∃ x, a < f x ∧ f x < b := by
  obtain ⟨c, h₁, h₂⟩ := exists_between h
  obtain ⟨x, hx, he⟩ := DedekindCut.lt_iff_exists.mp h₁
  exact ⟨word x, hx, he.trans_lt h₂⟩

private instance : WellFoundedLT Tie :=
  (inferInstance : IsWellOrder Tie WellOrderingRel).wf

private abbrev Index := BranchCard.I
private abbrev keyOf (x : List J) (i : Index) := code A x i

private theorem least {x : List J} {P : Index → Prop} (hp : ∃ i, P i) :
    ∃ i, P i ∧ ∀ j, P j → keyOf x i ≤ keyOf x j := by
  obtain ⟨_, ⟨i, hi, rfl⟩, h⟩ := wellFounded_lt.has_min (keyOf x '' {i | P i})
    ((show Set.Nonempty {i | P i} from hp).image _)
  exact ⟨i, hi, fun j hj ↦ le_of_not_gt (h _ (mem_image_of_mem _ hj))⟩

private def branch (x : List J) (s : Bool) (i : Index) (u : List J) :=
  f (x ++ (s, i) :: u)

private theorem below (x : List J) (i : Index) (u : List J) :
    branch x true i u < f x :=
  principal_lt_principal.mpr
    (LotOrder.before _ (key_injective A) x _ u (Sum.Lex.inl_lt_inr _ _))

private theorem above (x : List J) (i : Index) (u : List J) :
    f x < branch x false i u :=
  principal_lt_principal.mpr
    (LotOrder.after _ (key_injective A) x _ u (Sum.Lex.inr_lt_inr_iff.mpr
      (Sum.Lex.inl_lt_inr _ _)))

private theorem compare_left {x : List J} {i j : Index} (h : keyOf x i < keyOf x j)
    (u v : List J) : branch x true i u < branch x true j v :=
  principal_lt_principal.mpr (LotOrder.less _ (key_injective A) x _ _ u v
    (Sum.Lex.inl_lt_inl_iff.mpr h))

private theorem compare_right {x : List J} {i j : Index} (h : keyOf x i < keyOf x j)
    (u v : List J) : branch x false j u < branch x false i v :=
  principal_lt_principal.mpr (LotOrder.less _ (key_injective A) x _ _ u v
    (Sum.Lex.inr_lt_inr_iff.mpr (Sum.Lex.inr_lt_inr_iff.mpr h)))

private def level (x : List J) (n : ℕ) := {a : C | ∃ u : List J, u.length ≤ n ∧ f (x ++ u) = a}

private theorem extreme (x : List J) (n : ℕ) :
    ∃ a ∈ level x n, ∃ b ∈ level x n, ∀ c ∈ level x n, a ≤ c ∧ c ≤ b := by
  induction n generalizing x with
  | zero =>
    have hx : f x ∈ level x 0 := ⟨[], le_rfl, by simp⟩
    refine ⟨_, hx, _, hx, ?_⟩
    rintro _ ⟨u, h, rfl⟩
    simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero h)]
  | succ n ih =>
    obtain ⟨i, -, hi⟩ := least (x := x) (P := fun _ ↦ True) ⟨Classical.arbitrary _, trivial⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, _, -, hl⟩ := ih (x ++ [(true, i)])
    obtain ⟨_, -, _, ⟨v, hv, rfl⟩, hr⟩ := ih (x ++ [(false, i)])
    simp only [List.append_assoc, List.singleton_append] at hl hr
    have ha := below x i u
    have hb := above x i v
    refine ⟨_, ⟨(true, i) :: u, Nat.succ_le_succ hu, rfl⟩, _,
      ⟨(false, i) :: v, Nat.succ_le_succ hv, rfl⟩, ?_⟩
    rintro _ ⟨(_ | ⟨⟨(_ | _), j⟩, w⟩), hw, rfl⟩
    · simpa [branch] using And.intro ha.le hb.le
    · refine ⟨(ha.trans (above x j w)).le, ?_⟩
      rcases (hi j trivial).eq_or_lt with e | e
      · obtain rfl := (code A x).injective e
        exact (hr _ ⟨w, Nat.le_of_succ_le_succ hw, by simp⟩).2
      exact (compare_right e w v).le
    · refine ⟨?_, ((below x j w).trans hb).le⟩
      rcases (hi j trivial).eq_or_lt with e | e
      · obtain rfl := (code A x).injective e
        exact (hl _ ⟨w, Nat.le_of_succ_le_succ hw, by simp⟩).1
      exact (compare_left e u w).le


private def Straddle (S : Set C) (c : C) :=
  (∀ a < c, ∃ y ∈ S, a < y ∧ y < c) ∧ (∀ b > c, ∃ y ∈ S, c < y ∧ y < b)

private theorem narrow {x : List J} {j : J} {n : ℕ} {a b c : C}
    (h : Straddle (level x (n + 1)) c) (ha : a ∈ level (x ++ [j]) n)
    (hb : b ∈ level (x ++ [j]) n) (hac : a < c) (hcb : c < b) :
    Straddle (level (x ++ [j]) n) c := by
  have hh {y} (hy : y ∈ level x (n + 1)) (hay : a < y) (hyb : y < b) :
      y ∈ level (x ++ [j]) n := by
    obtain ⟨u, -, rfl⟩ := ha
    obtain ⟨v, -, rfl⟩ := hb
    obtain ⟨w, hw, rfl⟩ := hy
    by_cases hp : x ++ [j] <+: x ++ w
    · obtain ⟨t, ht⟩ := hp
      refine ⟨t, ?_, congrArg f ht⟩
      have := congrArg List.length ht
      simp only [List.length_append, List.length_singleton] at this
      omega
    have h₀ := LotOrder.outside _ (key_injective A) _ _ hp
    exact (hay.not_ge (principal_lt_principal.mpr
      ((h₀ u).mp ((h₀ v).mpr (principal_lt_principal.mp hyb)))).le).elim
  constructor
  · intro z hz
    obtain ⟨y, hy, hyz, hyc⟩ := h.1 _ (max_lt hz hac)
    exact ⟨y, hh hy (lt_of_le_of_lt (le_max_right _ _) hyz) (hyc.trans hcb),
      lt_of_le_of_lt (le_max_left _ _) hyz, hyc⟩
  · intro z hz
    obtain ⟨y, hy, hyc, hyz⟩ := h.2 _ (lt_min hz hcb)
    exact ⟨y, hh hy (hac.trans hyc) (hyz.trans_le (min_le_right _ _)),
      hyc, hyz.trans_le (min_le_left _ _)⟩

private theorem no_straddle {c : C} (hc : ∀ x, f x ≠ c) (x : List J) (n : ℕ) :
    ¬Straddle (level x n) c := by
  induction n generalizing x with
  | zero =>
    intro h
    rcases (hc x).lt_or_gt with h₁ | h₁
    · obtain ⟨_, ⟨u, hu, rfl⟩, hl, -⟩ := h.1 _ h₁
      simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hu)] at hl
    · obtain ⟨_, ⟨u, hu, rfl⟩, -, hl⟩ := h.2 _ h₁
      simp [List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hu)] at hl
  | succ n ih =>
    intro h
    rcases (hc x).lt_or_gt with hx | hx
    · have step {y} (hy : y ∈ level x (n + 1)) (hl : f x < y) :
          ∃ i u, u.length ≤ n ∧ branch x false i u = y := by
        obtain ⟨(_ | ⟨⟨(_ | _), i⟩, u⟩), hu, rfl⟩ := hy
        · simp at hl
        · exact ⟨i, u, Nat.le_of_succ_le_succ hu, rfl⟩
        · exact ((below x i u).not_ge hl.le).elim
      obtain ⟨y, hy, hxy, hyc⟩ := h.1 _ hx
      obtain ⟨i, u, hu, rfl⟩ := step hy hxy
      obtain ⟨j, ⟨v, hv, hvc⟩, hj⟩ := least (x := x)
        (P := fun j ↦ ∃ v : List J, v.length ≤ n ∧ branch x false j v < c) ⟨i, u, hu, hyc⟩
      obtain ⟨_, -, b, hb, hmax⟩ := extreme (x ++ [(false, j)]) n
      have hv' : branch x false j v ∈ level (x ++ [(false, j)]) n :=
        ⟨v, hv, by simp [branch]⟩
      rcases lt_or_ge b c with hbc | hbc
      · obtain ⟨z, hz, hbz, hzc⟩ := h.1 _ hbc
        obtain ⟨k, w, hw, rfl⟩ := step hz
          ((above x j v).trans_le ((hmax _ hv').2.trans hbz.le))
        rcases (hj k ⟨w, hw, hzc⟩).eq_or_lt with e | e
        · obtain rfl := (code A x).injective e
          exact hbz.not_ge (hmax _ ⟨w, hw, by simp [branch]⟩).2
        exact hbz.not_ge ((compare_right e w v).le.trans (hmax _ hv').2)
      · apply ih _ (narrow h hv' hb hvc _)
        obtain ⟨_, -, rfl⟩ := hb
        exact lt_of_le_of_ne hbc (hc _).symm
    · have step {y} (hy : y ∈ level x (n + 1)) (hl : y < f x) :
          ∃ i u, u.length ≤ n ∧ branch x true i u = y := by
        obtain ⟨(_ | ⟨⟨(_ | _), i⟩, u⟩), hu, rfl⟩ := hy
        · simp at hl
        · exact ((above x i u).not_ge hl.le).elim
        · exact ⟨i, u, Nat.le_of_succ_le_succ hu, rfl⟩
      obtain ⟨y, hy, hyc, hxy⟩ := h.2 _ hx
      obtain ⟨i, u, hu, rfl⟩ := step hy hxy
      obtain ⟨j, ⟨v, hv, hvc⟩, hj⟩ := least (x := x)
        (P := fun j ↦ ∃ v : List J, v.length ≤ n ∧ c < branch x true j v) ⟨i, u, hu, hyc⟩
      obtain ⟨a, ha, _, -, hmin⟩ := extreme (x ++ [(true, j)]) n
      have hv' : branch x true j v ∈ level (x ++ [(true, j)]) n :=
        ⟨v, hv, by simp [branch]⟩
      rcases lt_or_ge c a with hca | hca
      · obtain ⟨z, hz, hzc, hza⟩ := h.2 _ hca
        obtain ⟨k, w, hw, rfl⟩ := step hz
          (hza.trans_le ((hmin _ hv').1.trans (below x j v).le))
        rcases (hj k ⟨w, hw, hzc⟩).eq_or_lt with e | e
        · obtain rfl := (code A x).injective e
          exact hza.not_ge (hmin _ ⟨w, hw, by simp [branch]⟩).1
        exact hza.not_ge ((hmin _ hv').1.trans (compare_left e v w).le)
      · apply ih _ (narrow h ha hv' _ hvc)
        obtain ⟨_, -, rfl⟩ := ha
        exact lt_of_le_of_ne hca (hc _)


-- An original vertex cannot lie in the closure of a countable set missing it.
private def Remote (c : C) :=
  ∀ S : Set C, S.Countable → c ∈ closure S → c ∈ S

private theorem remote_old {c : C} (h : Remote c) : ∃ x, f x = c := by
  by_contra! hc
  have leftClose : ∃ n, ∀ a < c, ∃ y ∈ level [] n, a < y ∧ y < c := by
    by_contra! h'
    choose a ha hs using h'
    have hl : IsLUB (range a) c := by
      refine ⟨by rintro _ ⟨n, rfl⟩; exact (ha n).le, fun z hz ↦ le_of_not_gt fun hz' ↦ ?_⟩
      obtain ⟨u, hzu, huc⟩ := inside hz'
      exact huc.not_ge (hs u.length (f u) ⟨u, le_rfl, rfl⟩
        ((hz (mem_range_self _)).trans_lt hzu))
    obtain ⟨n, hn⟩ := h _ (countable_range a) (hl.mem_closure (range_nonempty _))
    exact (ha n).ne hn
  have rightClose : ∃ n, ∀ b > c, ∃ y ∈ level [] n, c < y ∧ y < b := by
    by_contra! h'
    choose b hb ht using h'
    have hr : IsGLB (range b) c := by
      refine ⟨by rintro _ ⟨n, rfl⟩; exact (hb n).le, fun z hz ↦ le_of_not_gt fun hz' ↦ ?_⟩
      obtain ⟨u, hcu, huz⟩ := inside hz'
      exact (huz.trans_le (hz (mem_range_self _))).not_ge
        (ht u.length (f u) ⟨u, le_rfl, rfl⟩ hcu)
    obtain ⟨n, hn⟩ := h _ (countable_range b) (hr.mem_closure (range_nonempty _))
    exact (hb n).ne hn.symm
  obtain ⟨n, hn⟩ := leftClose
  obtain ⟨m, hm⟩ := rightClose
  apply no_straddle hc [] (max n m)
  constructor
  · intro a ha
    obtain ⟨_, ⟨u, hu, rfl⟩, h₁, h₂⟩ := hn a ha
    exact ⟨_, ⟨u, hu.trans (le_max_left _ _), rfl⟩, h₁, h₂⟩
  · intro b hb
    obtain ⟨_, ⟨u, hu, rfl⟩, h₁, h₂⟩ := hm b hb
    exact ⟨_, ⟨u, hu.trans (le_max_right _ _), rfl⟩, h₁, h₂⟩

-- Move each member of S strictly towards the vertex to obtain an old vertex.
private theorem lower_bound (x : List J) {S : Set C} (hn : f x ∉ S) (hc : f x ∈ closure S) :
    LotCard.label x ≤ #S := by
  have near (y : S) : ∃ z : X, z ≠ pt x ∧
      (y.val < principal z ∧ z < pt x ∨ pt x < z ∧ principal z < y.val) := by
    rcases lt_or_gt_of_ne (show y.val ≠ f x from fun e ↦ hn (e ▸ y.property)) with h | h
    · obtain ⟨z, hz, h'⟩ := inside h
      have ht := principal_lt_principal.mp h'
      exact ⟨pt z, ht.ne, Or.inl ⟨hz, ht⟩⟩
    · obtain ⟨z, hz, h'⟩ := inside h
      have ht := principal_lt_principal.mp hz
      exact ⟨pt z, ht.ne.symm, Or.inr ⟨ht, h'⟩⟩
  choose g hg hf using near
  refine (lower x (S := range g) ?_ ?_).trans mk_range_le
  · rintro ⟨y, hy⟩
    exact hg y hy
  apply mem_closure_iff.mpr
  intro U ho hx
  obtain ⟨a, b, ⟨ha, hb⟩, h⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
  obtain ⟨y, ⟨hy, hz⟩, hs⟩ := mem_closure_iff.mp hc _ isOpen_Ioo
    (show f x ∈ Ioo (principal a) (principal b) from
      ⟨principal_lt_principal.mpr ha, principal_lt_principal.mpr hb⟩)
  refine ⟨_, h ?_, mem_range_self (f := g) ⟨y, hs⟩⟩
  rcases hf ⟨y, hs⟩ with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
  · exact ⟨principal_lt_principal.mp (hy.trans h₁), h₂.trans hb⟩
  exact ⟨ha.trans h₁, principal_lt_principal.mp (h₂.trans hz)⟩

private theorem old_remote (x : List J) : Remote (f x) := by
  intro S hs hc
  by_contra hn
  exact (LotCard.large x).not_ge ((lower_bound x hn hc).trans
    (mk_le_aleph0_iff.mpr hs.to_subtype))

private abbrev Y := ↥(Iio (f []))

private theorem high (y : Y) : y.val < f [] := y.property

private theorem old_image (e : Y ≃ₜ Y) (x : List J) (y : Y) (hx : y.val = f x) :
    ∃ z, f z = (e y).val := by
  apply remote_old
  intro S hs hc
  have ho : IsOpenMap (Subtype.val : Y → C) := isOpen_Iio.isOpenMap_subtypeVal
  have he : e y ∈ closure ((Subtype.val : Y → C) ⁻¹' S) :=
    ho.preimage_closure_subset_closure_preimage hc
  let g : Y → C := Subtype.val ∘ e.symm
  have hmem := image_closure_subset_closure_image (show Continuous g from
    continuous_subtypeVal.comp e.symm.continuous) (mem_image_of_mem g he)
  have hg : g (e y) = f x := by simp [g, hx]
  rw [hg] at hmem
  obtain ⟨a, ha, h⟩ := old_remote x _ ((hs.preimage Subtype.val_injective).image g) hmem
  have h' : e.symm a = y := Subtype.ext (h.trans hx.symm)
  rw [← h', e.apply_symm_apply]
  exact ha


private theorem le_image (e : Y ≃ₜ Y) (x z : List J) (y : Y)
    (hx : f x = y.val) (hz : f z = (e y).val) :
    LotCard.label z ≤ LotCard.label x := by
  let v (a : A x) : Y := ⟨principal (lo x a),
    (principal_lt_principal.mpr (lo_lt x a)).trans (hx.trans_lt (high y))⟩
  have hw : y ∈ closure (range v) := by
    rw [closure_subtype, ← range_comp, ← hx]
    have h := image_closure_subset_closure_image
      (DedekindCut.continuous_principal (α := X)) (mem_image_of_mem _ (witness x))
    rw [← range_comp] at h
    exact h
  let g : Y → C := Subtype.val ∘ e
  have hm := image_closure_subset_closure_image
    (show Continuous g from continuous_subtypeVal.comp e.continuous) (mem_image_of_mem g hw)
  change g y ∈ closure (g '' range v) at hm
  rw [show g y = f z from hz.symm] at hm
  refine (lower_bound z ?_ hm).trans (mk_image_le.trans (mk_range_le.trans (sizeA x).le))
  rintro ⟨_, ⟨a, rfl⟩, he⟩
  have h : v a = y := e.injective (Subtype.ext (he.trans hz))
  exact (principal_lt_principal.mpr (lo_lt x a)).ne ((congrArg Subtype.val h).trans hx.symm)

private instance : Nonempty Y := ⟨⟨_, below [] (Classical.arbitrary _) []⟩⟩
private instance : NoMaxOrder Y where
  exists_gt y := by
    obtain ⟨a, ha, hb⟩ := inside (high y)
    exact ⟨⟨_, hb⟩, ha⟩

private instance : RigidSpace Y where
  out e := by
    let D := {y : Y | ∃ x, f x = y.val}
    have hd : Dense D := by
      apply dense_of_exists_between
      intro a b hab
      obtain ⟨x, ha, hb⟩ := inside (show a.val < b.val from hab)
      exact ⟨⟨_, hb.trans (high b)⟩, ⟨x, rfl⟩, ha, hb⟩
    apply Homeomorph.ext
    have he : D ⊆ {y | e y = y} := by
      rintro y ⟨x, hx⟩
      obtain ⟨z, hz⟩ := old_image e x y hx.symm
      have he := LotCard.inj (le_antisymm (le_image e x z y hx hz)
        (le_image e.symm z x (e y) hz (by simpa using hx)))
      exact Subtype.ext (hz.symm.trans ((congrArg f he).trans hx))
    exact fun x ↦ closure_minimal he (isClosed_eq e.continuous continuous_id) (hd x)

private theorem bdd (S : Set Y) (hs : S.Countable) : BddAbove S := by
  by_contra hn
  have h := not_bddAbove_iff.mp hn
  have hl : IsLUB (Subtype.val '' S) (f []) := by
    constructor
    · rintro _ ⟨y, -, rfl⟩
      exact (high y).le
    · intro z hz
      by_contra! hz'
      obtain ⟨y, hy, hzy⟩ := h (⟨z, hz'⟩ : Y)
      exact hzy.not_ge (hz (mem_image_of_mem _ hy))
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨a, ha, -⟩ := h y
  obtain ⟨t, -, ht⟩ := old_remote [] _ (hs.image Subtype.val)
    (hl.mem_closure ⟨_, mem_image_of_mem _ ha⟩)
  exact (high t).ne ht

private instance : OrderBot Y where
  bot := ⟨⊥, bot_lt_of_lt (high (Classical.arbitrary Y))⟩
  bot_le _ := show (⊥ : C) ≤ _ from bot_le

private instance : Inhabited Y := ⟨⊥⟩

private instance : CountablyCompactSpace Y :=
  countablyCompactSpace_of_omegaBounded (omegaBounded_of_countable_bddAbove bdd)

private theorem not_compact : ¬CompactSpace Y := by
  intro _
  obtain ⟨y, -, hy⟩ := isCompact_univ.exists_isGreatest (univ_nonempty (α := Y))
  obtain ⟨z, hz⟩ := exists_gt y
  exact hz.not_ge (hy (mem_univ z))

private theorem not_meta : ¬MetacompactSpace Y :=
  fun _ ↦ not_compact compactSpace_of_metacompactSpace_of_countablyCompactSpace

private theorem not_para : ¬ParacompactSpace Y := fun _ ↦ not_meta inferInstance

private theorem not_real : ¬RealcompactSpace Y := by
  intro _
  have : PseudocompactSpace Y := .of_countablyCompactSpace
  exact not_compact RealcompactSpace.compactSpace

private theorem not_seq : ¬SequentiallyDiscreteSpace Y := by
  intro _
  obtain ⟨u, hu⟩ := Nat.exists_strictMono Y
  have he := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    (tendsto_atTop_ciSup hu.monotone (bdd _ (countable_range u)))
  obtain ⟨n, hn⟩ := eventually_atTop.1 he
  exact (hu (Nat.lt_succ_self n)).ne ((hn n le_rfl).trans (hn (n+1) (Nat.le_succ n)).symm)

private theorem no_dispersion : ¬HasCountableDispersionSet Y := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  obtain ⟨x, hx⟩ := bdd D hd
  obtain ⟨y, hy⟩ := exists_gt x
  obtain ⟨z, hz⟩ := exists_gt y
  have hs : Icc y z ⊆ Dᶜ := fun _ hp hq ↦ hy.not_ge (hp.1.trans (hx hq))
  exact hz.ne (ht _ hs isPreconnected_Icc (left_mem_Icc.mpr hz.le) (right_mem_Icc.mpr hz.le))


private theorem ordered : ∃ o : LinearOrder Y, @OrderTopology Y _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

end

public section

/-- TBE-OP-6858. A rigid linearly ordered space failing paracompactness. -/
theorem op6858 : Curated100Frontier6858 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_para⟩

/-- TBE-OP-7014. A rigid linearly ordered space failing metacompactness. -/
theorem op7014 : Curated100Frontier7014 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_meta⟩

/-- TBE-OP-7045. A rigid linearly ordered space failing hereditary paracompactness. -/
theorem op7045 : Curated100Frontier7045 :=
  ⟨Y, inferInstance, ordered, inferInstance,
    fun _ ↦ not_para CompactHausdorff.hereditarilyParacompact_paracompact⟩

/-- TBE-OP-7318. A rigid linearly ordered space failing realcompactness. -/
theorem op7318 : Curated100Frontier7318 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_real⟩

/-- TBE-OP-8205. A rigid linearly ordered space failing total separation. -/
theorem op8205 : Curated100Frontier8205 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ no_dispersion inferInstance⟩

/-- TBE-OP-8218. A rigid linearly ordered space of nonzero dimension. -/
theorem op8218 : Curated100Frontier8218 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ no_dispersion inferInstance⟩

/-- TBE-OP-8256. A rigid linearly ordered space failing the P-space property. -/
theorem op8256 : Curated100Frontier8256 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ not_seq PSpace.sequentiallyDiscreteSpace⟩

/-- TBE-OP-8371. A rigid linearly ordered space failing total disconnectedness. -/
theorem op8371 : Curated100Frontier8371 :=
  ⟨Y, inferInstance, ordered, inferInstance, fun _ ↦ no_dispersion inferInstance⟩

/-- TBE-OP-8388. A rigid linearly ordered space with a strictly increasing convergent sequence. -/
theorem op8388 : Curated100Frontier8388 :=
  ⟨Y, inferInstance, ordered, inferInstance, not_seq⟩

/-- TBE-OP-8446. A rigid linearly ordered space with an infinite compact subspace. -/
theorem op8446 : Curated100Frontier8446 :=
  ⟨Y, inferInstance, ordered, inferInstance,
    fun _ ↦ not_seq AnticompactSpace.sequentiallyDiscreteSpace⟩

/-- TBE-OP-8525. A rigid linearly ordered space without a countable dispersion set. -/
theorem op8525 : Curated100Frontier8525 :=
  ⟨Y, inferInstance, ordered, inferInstance, no_dispersion⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidRay
