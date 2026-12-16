/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.General.Bundle24
public import TopologyByExample.Spaces.SetTheoretic.Bundle10
import all TopologyByExample.Theorems.AlgebraicTopology.Bundle03
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle04
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle18

/-!
# `TopologyByExample.Spaces.DomainTheory.Bundle05`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.ChenScott
section _Consolidated_001

/-!
# The Scott topology of the selected sub-dcpo

We give a direct proof of the Scott topology assertion in Yuxu Chen's
*A non-sober core-compact meet-continuous dcpo*, using a single reference
mask to absorb a diagonal sequence of proposed counterexamples.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample.ChenDcpo

open Chen

private theorem scott_above {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x y : ChenDcpo} (hx : x ∈ U) (hxy : x ≤ y) : y ∈ U :=
  isSaturated_iff_forall_specLE.mp ho.1 _ hx _ (spec_iff.mpr hxy)

private theorem scott_seq {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x : ChenDcpo} (hx : x ∈ U) (s : ℕ → ChenDcpo) (hm : Monotone s) (hl : ∀ n, s n ≤ x)
    (ht : Tendsto s atTop (𝓝 x)) : ∀ᶠ n in atTop, s n ∈ U := by
  have hd : DirectedOn SpecLE (range s) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨_, mem_range_self (max i j), spec_iff.mpr (hm (le_max_left i j)),
      spec_iff.mpr (hm (le_max_right i j))⟩
  have hu : IsSpecLUB (range s) x := by
    apply lub_of_closure (mem_closure_of_tendsto ht (Eventually.of_forall fun _ ↦ mem_range_self _))
    rintro _ ⟨i,rfl⟩
    exact hl i
  obtain ⟨_, ⟨i,rfl⟩, hi⟩ := ho.2 _ (range_nonempty _) hd _ hu hx
  exact eventually_atTop.mpr ⟨i, fun _ h ↦ scott_above ho hi (hm h)⟩

private theorem scott_ground {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x : ChenDcpo} (hx : x ∈ U) (hz : x.val.h = 0) :
    ∃ n, cyl (-1) x.val.A n ⊆ U := by
  let s := fun n ↦ ground fun j ↦ if j < n then x.val.A j else Finset.univ
  have hm : Monotone s := by
    intro n m h
    refine ⟨le_rfl, fun j ↦ ?_⟩
    dsimp [s, ground, floorPt]
    split_ifs <;> first | exact Finset.Subset.refl _ | exact Finset.subset_univ _ | omega
  have hl (n) : s n ≤ x := by
    refine ⟨x.val.low, fun j ↦ ?_⟩
    dsimp [s, ground, floorPt]
    split <;> first | exact Finset.Subset.refl _ | exact Finset.subset_univ _
  have ht : Tendsto s atTop (𝓝 x) := by
    apply tendsto_nhds.mpr
    intro W hw hmem
    obtain ⟨t, ht, n, hn⟩ := hw x hmem
    rw [hz] at ht
    filter_upwards [eventually_ge_atTop n] with i hi
    exact hn ⟨ht, fun j hj ↦ by simp [s, ground, floorPt, hj.trans_le hi]⟩
  obtain ⟨n, hn⟩ := (scott_seq ho hx s hm hl ht).exists
  refine ⟨n, fun y hy ↦ scott_above ho hn ⟨y.val.low, fun j ↦ ?_⟩⟩
  dsimp [s, ground, floorPt]
  split
  · exact hy.2 j ‹_›
  · exact Finset.subset_univ _

private theorem follow {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x : ChenDcpo} (hx : x ∈ U) (hp : 0 < x.val.h) {b : Key} (hb : Fits x.val.h (refMask b)) :
    ∃ a, Tracks (selection.choose a) x.val b ∧ ∀ᶠ n in atTop, pt a n ∈ U := by
  obtain ⟨c,m,he⟩ := x.mem.resolve_left hp.ne'
  obtain rfl := ChenDcpo.ext (x := x) (y := pt c m) he
  obtain ⟨a, ha⟩ := selection.choose_spec.chain c m b hp hb
  exact ⟨a, ha, scott_seq ho hx (pt a) (fun _ _ h ↦ ha.1.mono h)
    ha.1.le (tendsto_pt ha.1)⟩

private theorem lower {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x : ChenDcpo} (hx : x ∈ U) (hp : 0 < x.val.h) :
    ∃ r ∈ U, r ≤ x ∧ 0 < r.val.h ∧ r.val.h < x.val.h := by
  obtain ⟨c,_,_⟩ := x.mem.resolve_left hp.ne'
  have hb : Fits x.val.h (refMask (0,0,c)) := by
    intro j
    simpa [refMask] using cap_pos x.val.h j
  obtain ⟨a, ha, hU⟩ := follow ho hx hp hb
  obtain ⟨n, hn, hpos⟩ := (hU.and (ha.1.height 0 hp)).exists
  exact ⟨pt a n, hn, ha.1.le n, hpos, (ha.2 n).1⟩

private theorem scott_positive {U : Set ChenDcpo} (ho : IsScottOpenSpec U)
    {x : ChenDcpo} (hx : x ∈ U) (hp : 0 < x.val.h) :
    ∃ t < x.val.h, ∃ n, cyl t x.val.A n ⊆ U := by
  obtain ⟨r, hr, hrx, hrp, hlt⟩ := lower ho hx hp
  obtain ⟨t, hrt, htx⟩ := exists_between hlt
  obtain ⟨m, hm, hdiag⟩ := diagonal hrt (htx.trans x.val.high).le
  refine ⟨t, htx, ?_⟩
  by_contra hbad
  have hmiss (i : ℕ) : ∃ y ∈ cyl t x.val.A (m * (i + 1)), y ∉ U :=
    not_subset.mp fun he ↦ hbad ⟨_, he⟩
  choose y hy hout using hmiss
  have hfit (i) : Fits t (y i).val.A := fun j ↦
    ((y i).val.fits (hrp.trans (hrt.trans (hy i).1)) j).trans_le (cap_anti (hy i).1.le j)
  obtain ⟨b, hb, he⟩ := hdiag (fun i ↦ (y i).val.A) hfit
  obtain ⟨l, hl⟩ := eventually_atTop.mp he
  obtain ⟨a, ha, haU⟩ := follow ho hr hrp hb
  obtain ⟨n, hn, hnl⟩ := (haU.and (eventually_ge_atTop l)).exists
  obtain ⟨hu, k, hk, hfront, htail⟩ := ha.2 n
  let i := k / m
  have hi : k < m * (i + 1) := by
    rw [Nat.mul_comm]
    exact (Nat.div_lt_iff_lt_mul hm).mp (Nat.lt_succ_self _)
  refine hout i (scott_above ho hn ⟨(hu.trans (hrt.trans (hy i).1)).le, fun j ↦ ?_⟩)
  change (y i).val.A j ⊆ (selection.choose a n).A j
  by_cases hj : j < k
  · rw [hfront j hj]
    exact ((hy i).2 j (hj.trans hi)).trans (hrx.2 j)
  · have hkj := le_of_not_gt hj
    exact (hl j (hnl.trans (hk.trans hkj)) i ((Nat.mul_div_le k m).trans hkj)).trans
      (htail j hkj)

instance : ScottTopologySpace ChenDcpo where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn hd x hs hx ↦ ?_⟩
      obtain ⟨s, hl, hc⟩ := DSpace.exists_lub_and_mem_closure D hn hd
      obtain rfl := hs.eq hl
      exact (mem_closure_iff.mp hc U ho hx).mono (inter_comm _ _).subset
    intro ho x hx
    rcases x.val.low.eq_or_lt with hz|hp
    · exact ⟨-1, by linarith, scott_ground ho hx hz.symm⟩
    exact scott_positive ho hx hp

end TopologyByExample.ChenDcpo

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.HeDcpo
section _Consolidated_002

/-!
# A locally compact, non-sober Scott dcpo

We use a variant of Zhengmao He's construction in *A locally compact dcpo
is not Scott sober*. The rational height coordinate gives the relevant dense
opens and the witnesses against compactness.


This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample.HeDcpo

open He


instance : Nonempty HeDcpo :=
  ⟨(maximal_point 0 (Classical.arbitrary Rank)).choose⟩

/-- Every neighbourhood contains a basic neighbourhood. -/
theorem refine_nhds {x : HeDcpo} {U : Set HeDcpo} (hu : U ∈ 𝓝 x) :
    ∃ s F, x ∈ W s F ∧ W s F ⊆ U := by
  obtain ⟨V,hv,ho,hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨s,F,hw,hk⟩ := basis ho hx
  exact ⟨s,F,hw,(W_subset_K _ _).trans (hk.trans hv)⟩

private theorem beyond (F : ℕ → Finset HeDcpo) (x : HeDcpo) :
    ∃ a : Rank, x.rk < a ∧ ∀ n, ∀ y ∈ F n, y.rk < a := by
  classical
  let D := fun n ↦ (insert x (F n)).image rk
  have hD (n) : (D n).Nonempty := ⟨_,Finset.mem_image_of_mem _ (Finset.mem_insert_self x _)⟩
  obtain ⟨a,ha⟩ := later fun n ↦ (D n).max' (hD n)
  have he (n) (y) (hy : y ∈ insert x (F n)) : y.rk < a :=
    (Finset.le_max' _ _ (Finset.mem_image_of_mem _ hy)).trans_lt (ha n)
  exact ⟨a,he 0 x (by simp),fun n y hy ↦ he n y (Finset.mem_insert_of_mem hy)⟩

instance : PreirreducibleSpace HeDcpo where
  isPreirreducible_univ := by
    classical
    rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
    obtain ⟨s,F,_,hF⟩ := refine_nhds (hu.mem_nhds hx)
    obtain ⟨t,G,_,hG⟩ := refine_nhds (hv.mem_nhds hy)
    obtain ⟨a,_,ha⟩ := beyond (fun _ ↦ F ∪ G) x
    obtain ⟨r,hr⟩ := exists_gt (max s t)
    obtain ⟨z,hz⟩ := maximal_point r a
    have he (w) (hw : w ∈ F ∪ G) (h : z ≤ w) : False := by
      obtain rfl := ((hz.cone w).mp h).resolve_right (by simp)
      exact (ha 0 z hw).ne hz.rank
    exact ⟨z,trivial,hF ⟨(le_max_left _ _).trans_lt (hr.trans_eq hz.height.symm),fun w hw ↦ he w
      (Finset.mem_union_left _ hw)⟩,hG ⟨(le_max_right _ _).trans_lt (hr.trans_eq hz.height.symm),
      fun w hw ↦ he w (Finset.mem_union_right _ hw)⟩⟩

/-- No point can lie above every point. -/
theorem not_soberSpace : ¬SoberSpace HeDcpo := by
  intro h
  have hi : IsIrreducible (univ : Set HeDcpo) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
  obtain ⟨t,ht⟩ := exists_gt x.ht
  obtain ⟨y,hy⟩ := maximal_point t x.rk
  have hle : y ≤ x := spec_iff.mp (specLE_iff_specializes.mpr (hx.specializes trivial))
  exact (ht.trans_eq hy.height.symm).not_ge (ht_mono hle)

/-- Countably many basic neighbourhoods cannot exclude all maximal points of high rank. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology HeDcpo := by
  intro h
  let x := Classical.arbitrary HeDcpo
  obtain ⟨V,hV⟩ := (𝓝 x).exists_antitone_basis
  choose s F hw hs using fun n ↦ refine_nhds (hV.mem n)
  obtain ⟨a,hx,ha⟩ := beyond F x
  obtain ⟨y,hy⟩ := maximal_point x.ht a
  have hxy : ¬x ≤ y := fun he ↦ hx.not_ge (hy.rank.symm.le.trans (rk_anti he))
  obtain ⟨n,_,hn⟩ := hV.toHasBasis.mem_iff.mp ((open_not_le y).mem_nhds hxy)
  apply (show ¬y ≤ y from hn (hs n ?_)) le_rfl
  refine ⟨(hw n).1.trans_eq hy.height.symm,fun w hw h ↦ ?_⟩
  obtain rfl := ((hy.cone w).mp h).resolve_right (by simp)
  exact (ha n y hw).ne hy.rank

/-- Upper rays give a countable family of dense opens with empty intersection. -/
theorem not_baireSpace : ¬BaireSpace HeDcpo := by
  intro h
  have hd (n : ℕ) : Dense {x : HeDcpo | (n : ℚ) < x.ht} := by
    obtain ⟨t,ht⟩ := exists_gt (n : ℚ)
    obtain ⟨x,hx⟩ := maximal_point t (Classical.arbitrary Rank)
    exact (open_height n).dense ⟨x,ht.trans_eq hx.height.symm⟩
  obtain ⟨x,hx⟩ := (dense_iInter_of_isOpen (fun n : ℕ ↦ open_height n) hd).nonempty
  obtain ⟨n,hn⟩ := exists_nat_gt x.ht
  exact hn.not_ge (show (n : ℚ) < x.ht from mem_iInter.mp hx n).le


private theorem lower_bound {E : Set HeDcpo} (he : E.Nonempty)
    (hl : ∀ x ∈ E, ∃ y ∈ E, y.ht < x.ht) : ¬IsCompact E := by
  intro h
  let V := fun y : E ↦ {z : HeDcpo | y.val.ht < z.ht}
  have : Nonempty E := he.to_subtype
  have hc : E ⊆ ⋃ y, V y := by
    intro x hx
    obtain ⟨y,hy,hy'⟩ := hl x hx
    exact mem_iUnion.mpr ⟨⟨y,hy⟩,hy'⟩
  have hd : Directed (· ⊆ ·) V := by
    intro y z
    rcases le_total y.val.ht z.val.ht with h|h
    · exact ⟨y,subset_rfl,fun _ he ↦ h.trans_lt he⟩
    exact ⟨z,fun _ he ↦ h.trans_lt he,subset_rfl⟩
  obtain ⟨y,hy⟩ := h.elim_directed_cover V (fun y ↦ open_height _) hc hd
  exact (lt_irrefl y.val.ht) (hy y.property)

/-- The height coordinate has no minimum. -/
theorem not_compactSpace : ¬CompactSpace HeDcpo := by
  intro h
  apply lower_bound univ_nonempty _ (isCompact_univ (X := HeDcpo))
  intro x _
  obtain ⟨t,ht⟩ := exists_lt x.ht
  obtain ⟨y,hy⟩ := maximal_point t x.rk
  exact ⟨y,trivial,hy.height.trans_lt ht⟩

/-- The positive-height maximal points of one fixed rank can be realized as the
intersection of two compact saturated sets. -/
theorem not_coherentSpace : ¬CoherentSpace HeDcpo := by
  intro h
  let a := Classical.arbitrary Rank
  let E := {x | ∃ s : ℚ, 0 < s ∧ Label s a ∅ x}
  have he : E.Nonempty := by
    obtain ⟨x,hx⟩ := maximal_point 1 a
    exact ⟨x,1,zero_lt_one,hx⟩
  have hl (x) (hx : x ∈ E) : ∃ y ∈ E, y.ht < x.ht := by
    obtain ⟨s,hs,hx⟩ := hx
    obtain ⟨t,ht,ht'⟩ := exists_between hs
    obtain ⟨y,hy⟩ := maximal_point t a
    exact ⟨y,⟨t,ht,hy⟩,hy.height.trans_lt (ht'.trans_eq hx.height.symm)⟩
  obtain ⟨b,hb⟩ := later fun _ ↦ a
  have hex (t : ℚ) (ht : t ≤ 0) : ∃ x, Label t b E x := by
    let g : Data := fun i ↦ Γ a i.2.1 i.2.2
    have hg : Allowed t g := fun i ↦
      (marker_le _ i).trans (by have := margin t i; omega)
    have ha : Admits t g E := by
      constructor
      · rintro x y hxy ⟨s,hs,hx⟩
        obtain rfl := ((hx.cone y).mp hxy).resolve_right (by simp)
        exact ⟨s,hs,hx⟩
      · rintro x ⟨s,hs,hx⟩
        exact ht.trans_lt (hs.trans_eq hx.height.symm)
      · rintro x ⟨s,hs,hx⟩ i _
        rw [hx.rank]
    obtain ⟨x,hx,_⟩ := label_exists hg ha b (by
      rintro x ⟨s,_,hx⟩
      exact hx.rank.trans_lt (hb 0))
    exact ⟨x,hx⟩
  obtain ⟨x,hx⟩ := hex 0 le_rfl
  obtain ⟨y,hy⟩ := hex (-1) (by decide)
  have hxy : x ≠ y := by
    intro e
    exact (by decide : (0 : ℚ) ≠ -1) (hx.height.symm.trans ((congrArg ht e).trans hy.height))
  have hs : saturation {x} ∩ saturation {y} = E := by
    ext z
    simp only [mem_inter_iff,mem_saturation_iff,mem_singleton_iff,exists_eq_left,
      spec_iff,hx.cone,hy.cone]
    grind
  apply lower_bound he hl
  rw [← hs]
  exact CoherentSpace.isCompact_inter _ _ (IsCompact.saturation isCompact_singleton)
    (isSaturated_saturation _) (IsCompact.saturation isCompact_singleton)
    (isSaturated_saturation _)

end TopologyByExample.HeDcpo

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ScaleDcpo
section _Consolidated_003

/-!
# A second-countable non-sober Scott dcpo from a dominating scale

Following the stage strategy of Yuxu Chen's *A non-sober core-compact
meet-continuous dcpo*, we use a dominating scale to choose a sub-dcpo
of the reverse pointwise order on Baire space. The Scott topology is generated
by upper bounds on individual coordinates. Here the coordinates are unbounded,
so the topology is not core-compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Filter Set Topology TopologicalSpace
open scoped Ordinal

namespace TopologyByExample

namespace ScaleDcpo

open CardinalCharacteristics

private abbrev I := DominatingIndex
private abbrev Word := Σ n : ℕ, Fin n → ℕ
private abbrev Task := Word ⊕ (I × ℕ)


private def schedule : I ≃ Task × I := by
  have h := aleph0_lt_dominatingNumber.le
  have hi : #I = dominatingNumber := cardinal_dominatingIndex
  refine Classical.choice (Cardinal.eq.mp ?_)
  simp only [Task, mk_prod, mk_sum, lift_id, hi, mk_nat, Cardinal.mul_eq_left h h aleph0_ne_zero,
    Cardinal.add_eq_right h (mk_le_aleph0.trans h), Cardinal.mul_eq_self h]

private def targets (a : I) := exists_indexed_dominating.choose (schedule a).2

private def f (a : I) := DominatingScale.family targets a

private def step (p g : ℕ → ℕ) (n k : ℕ) : ℕ :=
  if k < n then p k else max (p k) (g k)

open Classical in
private def build (a : I) (old : ∀ b : I, b < a → ℕ → ℕ → ℕ) : ℕ → ℕ → ℕ :=
  match (schedule a).1 with
  | .inl w => fun _ k ↦ if h : k < w.1 then w.2 ⟨k, h⟩ else f a k
  | .inr (b, m) =>
    if h : b < a then
      if old b h m ≤ᶠ[atTop] f a then step (old b h m) (f a) else fun _ ↦ f a
    else fun _ ↦ f a

private def pt : I → ℕ → ℕ → ℕ := wellFounded_lt.fix build

private theorem pt_eq (a : I) : pt a = build a (fun b _ ↦ pt b) := by
  rw [pt, WellFounded.fix_eq]

private theorem tail (a : I) (n : ℕ) : pt a n =ᶠ[atTop] f a := by
  have he := pt_eq a
  unfold build at he
  split at he
  · rename_i w _
    rw [he]
    filter_upwards [eventually_ge_atTop w.1] with k hk
    simp [hk.not_gt]
  · split at he
    · split at he
      · rename_i h
        rw [he]
        filter_upwards [eventually_ge_atTop n, h] with k hk hl
        simp [step, hk.not_gt, max_eq_right hl]
      · rw [he]
    · rw [he]

private theorem rank {a b : I} {m n : ℕ} (h : pt a m ≤ pt b n) : a ≤ b := by
  by_contra! hba
  apply DominatingScale.not_eventually_le_family targets hba
  filter_upwards [tail a m, tail b n] with k ha hb
  change f a k ≤ f b k
  rw [← ha, ← hb]
  exact h k

private theorem shape (a : I) :
    (∀ n, pt a n = pt a 0) ∨ ∃ b m, pt a = step (pt b m) (f a) := by
  have he := pt_eq a
  unfold build at he
  split at he
  · left; intro n; rw [he]
  · split at he
    · split at he
      · exact Or.inr ⟨_, _, he⟩
      · left; intro n; rw [he]
    · left; intro n; rw [he]

private theorem extend (w : Word) : ∃ a, ∀ k (hk : k < w.1), pt a 0 k = w.2 ⟨k, hk⟩ := by
  obtain ⟨_, ⟨j, rfl⟩, _⟩ := exists_indexed_dominating.choose_spec 0
  obtain ⟨a, ha⟩ := schedule.surjective (.inl w, j)
  refine ⟨a, fun k hk ↦ ?_⟩
  rw [pt_eq a]
  simp [build, ha, hk]

private theorem approximate (b : I) (m : ℕ) (g : ℕ → ℕ) :
    ∃ a, pt a = step (pt b m) (f a) ∧ g ≤ᶠ[atTop] f a := by
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := exists_indexed_dominating.choose_spec
    (fun k ↦ max (f b k + 1) (g k))
  obtain ⟨a, ha⟩ := schedule.surjective (.inr (b, m), j)
  have he : ∀ᶠ k in atTop, f b k < f a k ∧ g k ≤ f a k := by
    filter_upwards [hj] with k hk
    have hl : exists_indexed_dominating.choose j k ≤ f a k := by
      simpa [targets, ha, f] using DominatingScale.le_family targets a k
    exact max_le_iff.mp (hk.trans hl)
  have hab : b < a := by
    rcases lt_trichotomy b a with h|h|h
    · exact h
    · obtain ⟨k, hk, _⟩ := he.exists
      exact False.elim (hk.ne (by rw [h]))
    · exact False.elim (DominatingScale.not_eventually_le_family targets h
        (he.mono fun _ hk ↦ hk.1.le))
  have hp : pt b m ≤ᶠ[atTop] f a := by
    filter_upwards [he, tail b m] with k hk heq
    exact heq.le.trans hk.1.le
  refine ⟨a, ?_, he.mono fun _ hk ↦ hk.2⟩
  rw [pt_eq a]
  simp [build, ha, hab, hp]

end ScaleDcpo

open ScaleDcpo in
/-- A function from one stage of the scale construction. -/
structure ScaleDcpo where
  /-- Values on the natural numbers, with smaller values higher in the order. -/
  val : ℕ → ℕ
  private mem : ∃ a n, val = pt a n

namespace ScaleDcpo

private def point (a : I) (n : ℕ) : ScaleDcpo := ⟨pt a n, a, n, rfl⟩

private theorem realize (p : ℕ → ℕ) (n : ℕ) :
    ∃ x : ScaleDcpo, ∀ k < n, x.val k = p k := by
  obtain ⟨a, ha⟩ := extend ⟨n, fun k ↦ p k⟩
  exact ⟨point a 0, ha⟩

instance : Nonempty ScaleDcpo := (realize 0 0).nonempty

/-- The basic open given by bounds on an initial segment. -/
def cyl (p : ℕ → ℕ) (n : ℕ) := {x : ScaleDcpo | ∀ k < n, x.val k ≤ p k}

instance : TopologicalSpace ScaleDcpo where
  IsOpen U := ∀ x ∈ U, ∃ n, cyl x.val n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ h1 h2 x hx := by
    obtain ⟨n, hn⟩ := h1 x hx.1
    obtain ⟨m, hm⟩ := h2 x hx.2
    exact ⟨max n m, fun y hy ↦ ⟨hn fun k hk ↦ hy k (hk.trans_le (le_max_left _ _)),
      hm fun k hk ↦ hy k (hk.trans_le (le_max_right _ _))⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨s, hs, hx⟩ := hx
    obtain ⟨n, hn⟩ := h s hs x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hs)⟩

private theorem open_bound (k m : ℕ) : IsOpen {x : ScaleDcpo | x.val k ≤ m} :=
  fun _ hx ↦ ⟨k + 1, fun _ hy ↦ (hy k (lt_add_one _)).trans hx⟩

/-- Specialisation is the reverse pointwise order. -/
theorem spec_iff {x y : ScaleDcpo} : SpecLE x y ↔ y.val ≤ x.val := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · exact fun h k ↦ h _ (open_bound k (x.val k)) (le_refl (x.val k))
  · intro h _ ho hx
    obtain ⟨n, hn⟩ := ho x hx
    exact hn fun k _ ↦ h k


private theorem eq_of_val {x y : ScaleDcpo} (h : x.val = y.val) : x = y := by
  cases x; cases y; congr

instance : T0Space ScaleDcpo := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  exact or_iff_not_imp_left.mpr fun h hy ↦
    hne (eq_of_val (le_antisymm (spec_iff.mp hy) (spec_iff.mp (not_not.mp h))))

instance : SecondCountableTopology ScaleDcpo := by
  let B := fun w : Word ↦ {x : ScaleDcpo | ∀ k (h : k < w.1), x.val k ≤ w.2 ⟨k, h⟩}
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_range B)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨w, rfl⟩ x hx
    exact ⟨w.1, fun _ hy k hk ↦ (hy k hk).trans (hx k hk)⟩
  · intro x U hx ho
    obtain ⟨n, hn⟩ := ho x hx
    exact ⟨_, mem_range_self (f := B) ⟨n, fun k ↦ x.val k⟩,
      fun _ _ ↦ le_rfl, hn⟩

private theorem step_anti (p g : ℕ → ℕ) : Antitone (step p g) := by
  intro i j hij k
  simp only [step]
  split_ifs <;> first | exact le_rfl | exact le_max_left _ _ | omega

private theorem limit_stage (a : I) (S : Set ℕ) (hs : S.Nonempty) :
    ∃ x : ScaleDcpo, (∀ n ∈ S, x.val ≤ pt a n) ∧
      ∀ k, ∃ n ∈ S, pt a n k = x.val k := by
  obtain ⟨i, hi⟩ := hs
  rcases shape a with he|⟨b, m, he⟩
  · refine ⟨point a 0, fun n _ ↦ ?_, fun _ ↦ ⟨i, hi, ?_⟩⟩
    · rw [he n]; exact le_rfl
    · rw [he i]; rfl
  by_cases hb : BddAbove S
  · refine ⟨point a (sSup S), fun n hn ↦ ?_, fun k ↦ ⟨_, Nat.sSup_mem ⟨i, hi⟩ hb, rfl⟩⟩
    change pt a _ ≤ pt a _
    rw [he]
    exact step_anti _ _ (le_csSup hb hn)
  · refine ⟨point b m, fun n _ k ↦ ?_, fun k ↦ ?_⟩
    · change pt b m k ≤ _
      rw [he]; simp [step]; split <;> simp
    · obtain ⟨n, hn, hkn⟩ := not_bddAbove_iff.mp hb k
      exact ⟨n, hn, by rw [he]; simp [step, hkn, point]⟩

private theorem infimum (D : Set ScaleDcpo) (hn : D.Nonempty) (hd : DirectedOn SpecLE D) :
    ∃ x : ScaleDcpo, (∀ y ∈ D, x.val ≤ y.val) ∧ ∀ k, ∃ y ∈ D, y.val k = x.val k := by
  let A := {a | ∃ n, point a n ∈ D}
  have ha : A.Nonempty := by
    obtain ⟨x, hx⟩ := hn
    obtain ⟨a, n, he⟩ := x.mem
    exact ⟨a, n, eq_of_val (y := point a n) he ▸ hx⟩
  obtain ⟨a, ⟨i, hi⟩, hmin⟩ := wellFounded_lt.has_min A ha
  obtain ⟨x, hle, he⟩ := limit_stage a {n | point a n ∈ D} ⟨i, hi⟩
  refine ⟨x, fun y hy ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨z, hz, haz, hyz⟩ := hd _ hi _ hy
    obtain ⟨b, m, hem⟩ := z.mem
    have hzb := eq_of_val (x := z) (y := point b m) hem
    subst z
    have hba : b ≤ a := rank (spec_iff.mp haz)
    have hbe := hba.antisymm (le_of_not_gt (hmin b ⟨m, hz⟩))
    subst b
    exact (hle m hz).trans (spec_iff.mp hyz)
  · obtain ⟨n, hn, heq⟩ := he k
    exact ⟨point a n, hn, heq⟩

instance : DSpace ScaleDcpo where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨x, hle, he⟩ := infimum D hn hd
    refine ⟨x, ⟨fun y hy ↦ spec_iff.mpr (hle y hy), fun u hu ↦
      spec_iff.mpr fun k ↦ ?_⟩, mem_closure_iff.mpr fun U ho hx ↦ ?_⟩
    · obtain ⟨y, hy, hk⟩ := he k
      exact hk ▸ spec_iff.mp (hu y hy) k
    · obtain ⟨n, hsub⟩ := ho x hx
      suffices ∃ y ∈ D, y ∈ cyl x.val n by
        obtain ⟨y, hy, hc⟩ := this
        exact ⟨y, hsub hc, hy⟩
      clear hsub
      induction n with
      | zero => exact hn.imp fun _ hy ↦ ⟨hy, fun _ hk ↦ (Nat.not_lt_zero _ hk).elim⟩
      | succ n ih =>
        obtain ⟨y, hy, hc⟩ := ih
        obtain ⟨z, hz, hzn⟩ := he n
        obtain ⟨w, hw, hyw, hzw⟩ := hd y hy z hz
        refine ⟨w, hw, fun k hk ↦ ?_⟩
        rcases (Nat.lt_succ_iff.mp hk).eq_or_lt with rfl|hl
        · exact (spec_iff.mp hzw _).trans hzn.le
        · exact (spec_iff.mp hyw k).trans (hc k hl)

instance : ScottTopologySpace ScaleDcpo where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn hd x hs hx ↦ ?_⟩
      obtain ⟨s, hl, hc⟩ := DSpace.exists_lub_and_mem_closure D hn hd
      obtain rfl := hs.eq hl
      exact (mem_closure_iff.mp hc U ho hx).mono (inter_comm _ _).subset
    intro h x hx
    by_contra hbad
    have hmiss (n : ℕ) : ∃ y ∈ cyl x.val n, y ∉ U :=
      not_subset.mp fun hn ↦ hbad ⟨n, hn⟩
    choose y hy hout using hmiss
    let g := fun k ↦ (Finset.range (k + 1)).sup fun n ↦ (y n).val k
    obtain ⟨b, m, hm⟩ := x.mem
    obtain ⟨a, ha, hg⟩ := approximate b m g
    rw [← hm] at ha
    have hanti : Antitone (pt a) := ha ▸ step_anti _ _
    have hd : DirectedOn SpecLE (range (point a)) := by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
      exact ⟨_, mem_range_self (max i j), spec_iff.mpr (hanti (le_max_left i j)),
        spec_iff.mpr (hanti (le_max_right i j))⟩
    have hl : IsSpecLUB (range (point a)) x := by
      constructor
      · rintro _ ⟨i, rfl⟩
        apply spec_iff.mpr
        change x.val ≤ pt a i
        rw [ha]
        intro k; simp only [step]; split <;> simp
      · intro z hz
        apply spec_iff.mpr
        intro k
        have hk : z.val k ≤ pt a (k + 1) k :=
          spec_iff.mp (hz _ (mem_range_self _)) k
        simpa [ha, step] using hk
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := h.2 _ (range_nonempty _) hd _ hl hx
    obtain ⟨l, hl⟩ := eventually_atTop.1 hg
    let n := max i l
    have hiy : (y n).val ≤ pt a i := by
      refine le_trans ?_ (hanti (le_max_left i l))
      change (y n).val ≤ pt a n
      rw [ha]
      intro k
      by_cases hk : k < n
      · simpa [step, hk] using hy n k hk
      · have hnk := le_of_not_gt hk
        have hkg : (y n).val k ≤ g k :=
          Finset.le_sup (f := fun j ↦ (y j).val k) (Finset.mem_range.mpr (Nat.lt_succ_of_le hnk))
        exact le_trans (hkg.trans (hl k ((le_max_right i l).trans hnk)))
          (by simp [step, hk])
    exact hout n (isSaturated_iff_forall_specLE.mp h.1 _ hi _ (spec_iff.mpr hiy))

open CardinalCharacteristics

private theorem diverges (x : ScaleDcpo) : Tendsto x.val atTop atTop := by
  obtain ⟨a, n, he⟩ := x.mem
  rw [he]
  exact (DominatingScale.strictMono_family targets a).tendsto_atTop.congr' (tail a n).symm

/-- Distinct ranks give distinct points. -/
theorem not_countable : ¬Countable ScaleDcpo := by
  intro h
  have hinj : Function.Injective (fun a ↦ point a 0) := by
    intro a b hab
    have he : pt a 0 = pt b 0 := congrArg ScaleDcpo.val hab
    exact (rank he.le).antisymm (rank he.ge)
  have : Countable I := hinj.countable
  exact aleph0_lt_dominatingNumber.not_ge
    (cardinal_dominatingIndex.ge.trans (mk_le_aleph0 (α := I)))

/-- The first coordinate takes arbitrarily large values. -/
theorem not_compactSpace : ¬CompactSpace ScaleDcpo := by
  intro h
  let W := fun n ↦ {z : ScaleDcpo | z.val 0 ≤ n}
  have hcov : univ ⊆ ⋃ n, W n :=
    fun z _ ↦ mem_iUnion.mpr ⟨z.val 0, le_refl (z.val 0)⟩
  have hd : Directed (· ⊆ ·) W :=
    fun i j ↦ ⟨max i j, fun z hx ↦ (show z.val 0 ≤ i from hx).trans (le_max_left i j),
      fun z hx ↦ (show z.val 0 ≤ j from hx).trans (le_max_right i j)⟩
  obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover W (open_bound 0) hcov hd
  obtain ⟨z, hz⟩ := realize (fun _ ↦ n + 1) 1
  exact Nat.not_succ_le_self n ((hz 0 (by decide)).ge.trans (hn (mem_univ z)))

/-- A fresh coordinate can be arbitrarily large in any nonempty open set. -/
theorem not_coreCompactSpace : ¬CoreCompactSpace ScaleDcpo := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty ScaleDcpo)
  obtain ⟨V, ho, hx, hv⟩ := h.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  obtain ⟨k, hk⟩ := ho x hx
  let W := fun n ↦ {z : ScaleDcpo | z.val k ≤ n}
  have hcov : univ ⊆ ⋃₀ range W :=
    fun z _ ↦ mem_sUnion.mpr ⟨_, mem_range_self (z.val k), le_refl (z.val k)⟩
  obtain ⟨F, hF, hf, hsub⟩ := hv.2 _ (by rintro _ ⟨n, rfl⟩; exact open_bound k n) hcov
  have h : ∀ U ∈ F, ∃ n, W n = U := fun U hu ↦ hF hu
  choose! f hf' using h
  obtain ⟨m, hm⟩ := (hf.image f).bddAbove
  obtain ⟨z, hz⟩ := realize (fun i ↦ if i = k then m + 1 else 0) (k + 1)
  have hmem : z ∈ V := hk fun i hi ↦ by simp [hz i (by omega), hi.ne]
  obtain ⟨U, hu, hzu⟩ := hsub hmem
  rw [← hf' U hu] at hzu
  have hle : z.val k ≤ m := le_trans hzu (hm (mem_image_of_mem f hu))
  simp [hz k (by omega)] at hle


instance : PreirreducibleSpace ScaleDcpo where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨n, hn⟩ := hu x hx
    obtain ⟨m, hm⟩ := hv y hy
    obtain ⟨z, hz⟩ := realize 0 (max n m)
    exact ⟨z, trivial, hn fun k hk ↦ by simp [hz k (hk.trans_le (le_max_left n m))],
      hm fun k hk ↦ by simp [hz k (hk.trans_le (le_max_right n m))]⟩

private theorem no_top (x : ScaleDcpo) (h : ∀ y : ScaleDcpo, SpecLE y x) : False := by
  obtain ⟨k, hk⟩ := ((diverges x).eventually (eventually_ge_atTop 1)).exists
  obtain ⟨z, hz⟩ := realize 0 (k + 1)
  have hle := spec_iff.mp (h z) k
  simp [hz k (by omega)] at hle
  exact Nat.not_lt_zero k (by omega)

/-- The irreducible whole space has no generic point. -/
theorem not_soberSpace : ¬SoberSpace ScaleDcpo := by
  intro h
  have hi : IsIrreducible (univ : Set ScaleDcpo) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
  exact no_top x fun _ ↦ specLE_iff_specializes.mpr (hx.specializes trivial)

/-- The coordinate zero sets are dense open with empty intersection. -/
theorem not_baireSpace : ¬BaireSpace ScaleDcpo := by
  intro h
  let U := fun k ↦ {x : ScaleDcpo | x.val k ≤ 0}
  have ho (k : ℕ) : IsOpen (U k) := open_bound _ _
  have hd (k : ℕ) : Dense (U k) := by
    obtain ⟨z, hz⟩ := realize 0 (k + 1)
    exact (ho k).dense ⟨z, (hz k (by omega)).le⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact no_top x fun y ↦ spec_iff.mpr fun k ↦
    le_trans (show x.val k ≤ 0 from mem_iInter.mp hx k) (Nat.zero_le _)

/-- There are two points with no common upper bound. -/
private theorem separated : ∃ x y : ScaleDcpo, ¬∃ z, SpecLE x z ∧ SpecLE y z := by
  by_contra! h
  have hd : DirectedOn SpecLE (univ : Set ScaleDcpo) := by
    intro x _ y _
    obtain ⟨z, hz⟩ := h x y
    exact ⟨z, trivial, hz⟩
  obtain ⟨x, hx, _⟩ := DSpace.exists_lub_and_mem_closure _ univ_nonempty hd
  exact no_top x fun y ↦ hx.1 y trivial

/-- Intersect the saturated ranges obtained by adjoining different limits. -/
theorem not_coherentSpace : ¬CoherentSpace ScaleDcpo := by
  intro h
  obtain ⟨x, y, hxy⟩ := separated
  let p := fun k ↦ min (x.val k) (y.val k)
  have hp : ∀ᶠ k in atTop, 0 < p k := by
    filter_upwards [(diverges x).eventually (eventually_ge_atTop 1),
      (diverges y).eventually (eventually_ge_atTop 1)] with k hx hy
    exact lt_min hx hy
  obtain ⟨l, hl⟩ := eventually_atTop.mp hp
  choose z hz using fun n ↦ realize (fun k ↦ if k = n + l then 0 else p k) (n + l + 1)
  have ht (w : ScaleDcpo) (hw : p ≤ w.val) : Tendsto z atTop (𝓝 w) := by
    apply tendsto_nhds.mpr
    intro U ho hu
    obtain ⟨m, hm⟩ := ho w hu
    filter_upwards [eventually_ge_atTop m] with n hn
    apply hm
    intro k hk
    rw [hz n k (by omega), ite_eq_right (show ¬ k = n + l by omega)]
    exact hw k
  let K := fun w ↦ saturation (insert w (range z))
  have hc : IsCompact (K x ∩ K y) := h.isCompact_inter _ _
    (IsCompact.saturation (ht x fun _ ↦ min_le_left _ _).isCompact_insert_range)
    (isSaturated_saturation _)
    (IsCompact.saturation (ht y fun _ ↦ min_le_right _ _).isCompact_insert_range)
    (isSaturated_saturation _)
  let W := fun k ↦ {w : ScaleDcpo | w.val k < p k}
  have ho (k : ℕ) : IsOpen (W k) :=
    fun w hw ↦ ⟨k + 1, fun _ hu ↦ lt_of_le_of_lt (hu k (lt_add_one _)) hw⟩
  have hcov : K x ∩ K y ⊆ ⋃ k, W k := by
    intro w hw
    have hhit : w ∈ saturation (range z) := by
      obtain ⟨a, ha, haw⟩ := mem_saturation_iff.mp hw.1
      obtain ⟨b, hb, hbw⟩ := mem_saturation_iff.mp hw.2
      rcases ha with rfl|ha
      · rcases hb with rfl|hb
        · exact (hxy ⟨_, haw, hbw⟩).elim
        exact mem_saturation_iff.mpr ⟨b, hb, hbw⟩
      exact mem_saturation_iff.mpr ⟨a, ha, haw⟩
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := mem_saturation_iff.mp hhit
    refine mem_iUnion.mpr ⟨n + l, lt_of_le_of_lt (spec_iff.mp hn _) ?_⟩
    simpa [hz n (n + l) (by omega)] using hl (n + l) (by omega)
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover W ho hcov
  let n := F.sup id + 1
  have hin (w) : z n ∈ K w :=
    mem_saturation_iff.mpr ⟨z n, Or.inr (mem_range_self _), spec_iff.mpr le_rfl⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hF ⟨hin x, hin y⟩)
  obtain ⟨hkF, hkw⟩ := mem_iUnion.mp hk
  have hkn : k < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hkF)
  change (z n).val k < p k at hkw
  rw [hz n k (by omega), ite_eq_right (show ¬ k = n + l by omega)] at hkw
  exact lt_irrefl _ hkw

end ScaleDcpo

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ScottCircles
section _Consolidated_004

/-!
# A Scott space containing small essential circles

Two increasing chains have a common supremum and additional maximal points above
successive initial segments. Each level carries a retract homeomorphic to the
four-point circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ScottCircles

/-- The labels of the two chains. -/
abbrev Label := Multiplicative (ZMod 2)

/-- The maximal points and the two chains of ordinary points. -/
inductive Point
  | tip (i : Option ℕ)
  | pt (s : Label) (n : ℕ)

open Point

instance : Countable Point := by
  let f : Point → Option ℕ ⊕ (Label × ℕ)
    | tip i => .inl i
    | pt s n => .inr (s, n)
  exact Function.Injective.countable (f := f) (by
    rintro (_ | _) (_ | _) <;> simp [f])

instance : Nontrivial Point := ⟨tip none, pt 1 0, by simp⟩

/-- A chain point precedes the common supremum and all tips at its own or later levels. -/
def rel : Point → Point → Prop
  | tip i, tip j => i = j
  | tip _, pt _ _ => False
  | pt s n, pt t m => s = t ∧ n ≤ m
  | pt _ _, tip none => True
  | pt _ n, tip (some m) => n ≤ m

variable {s t : Label} {n m : ℕ} {x y z : Point}

private theorem rel_self (x : Point) : rel x x := by cases x <;> simp [rel]

private theorem rel_trans (h : rel x y) (g : rel y z) : rel x z := by
  cases y with
  | tip i =>
    cases z with
    | pt _ _ => contradiction
    | tip j => rw [← show i = j from g]; exact h
  | pt t m =>
    cases x with
    | tip _ => contradiction
    | pt s n =>
      cases z with
      | tip i => cases i with
        | none => trivial
        | some k => exact h.2.trans g
      | pt u k => exact ⟨h.1.trans g.1, h.2.trans g.2⟩

private theorem rel_antisymm (h : rel x y) (g : rel y x) : x = y := by
  cases x <;> cases y <;> simp only [rel] at *
  · exact congrArg tip h
  · rw [h.1, le_antisymm h.2 g.2]

private theorem rel_all (h : ∀ n, rel (pt s n) x) : rel (tip none) x := by
  cases x with
  | pt t m => exact (Nat.not_succ_le_self m (h (m + 1)).2).elim
  | tip i => cases i with
    | none => rfl
    | some m => exact (Nat.not_succ_le_self m (h (m + 1))).elim

instance : TopologicalSpace Point where
  IsOpen U := (∀ x ∈ U, ∀ y, rel x y → y ∈ U) ∧ (∀ s, tip none ∈ U → ∃ n, pt s n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun _ hx _ h ↦ ⟨hu.1 _ hx.1 _ h, hv.1 _ hx.2 _ h⟩, fun s hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 s hs.1
    obtain ⟨m, hm⟩ := hv.2 s hs.2
    exact ⟨max n m, hu.1 _ hn _ ⟨rfl, le_max_left _ _⟩, hv.1 _ hm _ ⟨rfl, le_max_right _ _⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun _ ⟨u, hu, hx⟩ _ h ↦ ⟨u, hu, (hs u hu).1 _ hx _ h⟩, ?_⟩
    rintro s ⟨u, hu, hx⟩
    obtain ⟨n, hn⟩ := (hs u hu).2 s hx
    exact ⟨n, u, hu, hn⟩

private theorem spec_iff : SpecLE x y ↔ rel x y := by
  rw [specLE_iff_forall_isOpen]
  refine ⟨fun h ↦ ?_, fun g _ ho hx ↦ ho.1 _ hx _ g⟩
  have ho : IsOpen {z | ¬rel z y} := by
    refine ⟨fun a ha b hab hby ↦ ha (rel_trans hab hby), fun s hs ↦ ?_⟩
    exact not_forall.mp (fun g ↦ hs (rel_all g))
  by_contra hn
  exact h _ ho hn (rel_self y)

instance : T0Space Point := (t0Space_iff_inseparable _).mpr fun _ _ h ↦
  rel_antisymm (spec_iff.mp (specLE_iff_specializes.mpr h.symm.specializes))
    (spec_iff.mp (specLE_iff_specializes.mpr h.specializes))

private theorem directed_cases {D : Set Point} (hne : D.Nonempty) (hd : DirectedOn SpecLE D) :
    (∃ x ∈ D, IsSpecLUB D x) ∨
    (IsSpecLUB D (tip none) ∧ ∃ s, ∀ n, ∃ m ≥ n, pt s m ∈ D) := by
  by_cases hg : ∃ x ∈ D, IsSpecLUB D x
  · exact .inl hg
  right
  have no (i) : tip i ∉ D := by
    intro hi
    refine hg ⟨_, hi, fun x hx ↦ ?_, fun y h ↦ h _ hi⟩
    obtain ⟨y, _, h, g⟩ := hd _ hi _ hx
    have e : y = tip i := by
      have hy := spec_iff.mp h
      cases y with
      | pt _ _ => contradiction
      | tip j => exact congrArg tip (Eq.symm hy)
    exact e ▸ g
  obtain ⟨a, ha⟩ := hne
  cases a with
  | tip i => exact (no i ha).elim
  | pt s k =>
    have sub (d) (h : d ∈ D) : ∃ j, d = pt s j := by
      obtain ⟨b, hb, h₁, h₂⟩ := hd _ ha _ h
      cases b with
      | tip i => exact (no i hb).elim
      | pt t m =>
        have h₃ : s = t := (spec_iff.mp h₁).1
        subst t
        cases d with
        | tip i => exact (no i h).elim
        | pt t n => exact ⟨n, by rw [(show t = s from (spec_iff.mp h₂).1)]⟩
    have late (n) : ∃ m ≥ n, pt s m ∈ D := by
      by_contra! g
      have hf : {j | pt s j ∈ D}.Finite := (finite_lt_nat n).subset fun j hj ↦
        lt_of_not_ge fun h ↦ g j h hj
      obtain ⟨l, hl, hmax⟩ := hf.exists_maximal ⟨k, ha⟩
      refine hg ⟨pt s l, hl, fun d h ↦ ?_, fun _ h ↦ h _ hl⟩
      obtain ⟨j, rfl⟩ := sub d h
      exact spec_iff.mpr ⟨rfl, le_of_not_gt fun h' ↦ h'.not_ge (hmax h h'.le)⟩
    refine ⟨⟨fun d h ↦ ?_, fun y hy ↦ spec_iff.mpr (rel_all (s := s) ?_)⟩, s, late⟩
    · obtain ⟨j, rfl⟩ := sub d h
      exact spec_iff.mpr trivial
    · intro n
      obtain ⟨m, hm, h⟩ := late n
      exact rel_trans (y := pt s m) ⟨rfl, hm⟩ (spec_iff.mp (hy _ h))

instance : ScottTopologySpace Point where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn hd a ha hu ↦ ?_⟩
      rcases directed_cases hn hd with ⟨x, hx, hl⟩ | ⟨hl, s, hs⟩
      · exact ⟨_, hx, ho.1 _ hu _ (spec_iff.mp (ha.2 _ hl.1))⟩
      obtain ⟨n, hn⟩ := ho.2 s (ho.1 _ hu _ (spec_iff.mp (ha.2 _ hl.1)))
      obtain ⟨m, hm, hD⟩ := hs n
      exact ⟨_, hD, ho.1 _ hn _ ⟨rfl, hm⟩⟩
    · rintro ⟨hu, hd⟩
      refine ⟨fun _ hx _ h ↦ isSaturated_iff_forall_specLE.mp hu _ hx _ (spec_iff.mpr h),
        fun s hs ↦ ?_⟩
      have hdir : DirectedOn SpecLE (range (pt s)) := by
        rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
        exact ⟨_, mem_range_self (max i j), spec_iff.mpr ⟨rfl, le_max_left _ _⟩,
          spec_iff.mpr ⟨rfl, le_max_right _ _⟩⟩
      have hl : IsSpecLUB (range (pt s)) (tip none) := by
        constructor
        · rintro _ ⟨n, rfl⟩
          exact spec_iff.mpr trivial
        · exact fun _ h ↦ spec_iff.mpr (rel_all fun n ↦ spec_iff.mp (h _ (mem_range_self n)))
      obtain ⟨_, ⟨n, rfl⟩, hh⟩ := hd _ (range_nonempty _) hdir _ hl hs
      exact ⟨n, hh⟩

instance : DSpace Point where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨x, hx⟩ : ∃ x, IsSpecLUB D x := by
      rcases directed_cases hn hd with ⟨x, _, h⟩ | ⟨h, _⟩
      · exact ⟨x, h⟩
      exact ⟨_, h⟩
    refine ⟨x, hx, mem_closure_iff.mpr fun U hu h ↦ ?_⟩
    obtain ⟨d, hd, hU⟩ := ((ScottTopologySpace.isOpen_iff_isScottOpenSpec U).mp hu).2 D hn hd x hx h
    exact ⟨d, hU, hd⟩

/-- The two least chain points already force a subcover. -/
theorem compact : CompactSpace Point := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_⟩
  obtain ⟨t, ht⟩ := (finite_range (fun s ↦ pt s 0)).isCompact.elim_finite_subcover U hu
    ((subset_univ _).trans hcov)
  refine ⟨t, fun x _ ↦ ?_⟩
  obtain ⟨s, hs⟩ : ∃ s, rel (pt s 0) x := by
    cases x with
    | tip i => exact ⟨1, by cases i <;> simp [rel]⟩
    | pt s n => exact ⟨s, rfl, Nat.zero_le n⟩
  obtain ⟨i, hi, hu'⟩ := mem_iUnion₂.mp (ht (mem_range_self s))
  exact mem_biUnion hi ((hu i).1 _ hu' x hs)

open TwoTops

private def branch (n : ℕ) : TwoTops Label → Point
  | a => tip none
  | b => tip (some n)
  | TwoTops.lower s => pt s n

private def collapse (n : ℕ) : Point → TwoTops Label
  | tip none => a
  | tip (some m) => if m = n then b else a
  | pt s m => if m ≤ n then lower s else a

private theorem retract (n : ℕ) : Function.LeftInverse (collapse n) (branch n) := by
  rintro (_ | _ | s) <;> simp [branch, collapse]

private theorem continuous_branch (n : ℕ) : Continuous (branch n) := by
  apply continuous_def.mpr
  intro U hu s hs
  exact ⟨hu.1 (pt s n) hs (tip none) trivial, hu.1 (pt s n) hs (tip (some n)) le_rfl⟩

private theorem continuous_collapse (n : ℕ) : Continuous (collapse n) := by
  apply continuous_def.mpr
  intro U hu
  constructor
  · intro x hx y hy
    change collapse n x ∈ U at hx
    change collapse n y ∈ U
    cases x with
    | tip i =>
      cases y with
      | pt _ _ => contradiction
      | tip j => exact (show i = j from hy) ▸ hx
    | pt s m =>
      have ha : a ∈ U := by
        by_cases hm : m ≤ n
        · exact (hu s (by simpa [collapse, hm] using hx)).1
        simpa [collapse, hm] using hx
      cases y with
      | tip i =>
        cases i with
        | none => exact ha
        | some j =>
          by_cases h : j = n
          · subst j
            have hm : m ≤ n := hy
            simpa [collapse] using (hu s (by simpa [collapse, hm] using hx)).2
          simpa [collapse, h] using ha
      | pt t j =>
        obtain ⟨rfl, hm⟩ : s = t ∧ m ≤ j := hy
        by_cases h : j ≤ n
        · simpa [collapse, h, hm.trans h] using hx
        simpa [collapse, h] using ha
  intro s h
  exact ⟨n + 1, by simpa [mem_preimage, collapse] using h⟩

/-- Each level and the common supremum carry a retract homeomorphic to the pseudocircle. -/
theorem circle_retract (n : ℕ) :
    ∃ i : C(TwoTops Label, Point), ∃ r : C(Point, TwoTops Label), Function.LeftInverse r i ∧
      i a = tip none ∧ i b = tip (some n) ∧ ∀ s, i (lower s) = pt s n :=
  ⟨⟨branch n, continuous_branch n⟩, ⟨collapse n, continuous_collapse n⟩,
    retract n, rfl, rfl, fun _ ↦ rfl⟩

/-- Every point belongs to a path connected four-point subspace through the common tip. -/
theorem pathConnected : PathPreconnectedSpace Point := by
  have h : PathPreconnectedSpace (TwoTops Label) := TwoTops.pathConnected
  have hj (n : ℕ) (x : TwoTops Label) : Joined (tip none) (branch n x) :=
    (h.joined a x).map (continuous_branch n)
  have hh (v : Point) : Joined (tip none) v := by
    cases v with
    | tip i => cases i with
      | none => exact Joined.refl _
      | some n => exact hj n b
    | pt s n => exact hj n (lower s)
  exact ⟨fun x y ↦ (hh x).symm.trans (hh y)⟩

/-- Every neighbourhood of the common tip contains a retract carrying an essential loop. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple Point := by
  intro h
  obtain ⟨V, hv, hc⟩ := h (tip none)
  obtain ⟨U, hu, ho, hh⟩ := mem_nhds_iff.mp hv
  have hlate : ∀ᶠ n : ℕ in Filter.atTop, ∀ s, pt s n ∈ U := by
    rw [Filter.eventually_all]
    intro s
    obtain ⟨m, hm⟩ := ho.2 s hh
    exact (Filter.eventually_ge_atTop m).mono fun n hn ↦ ho.1 _ hm _ ⟨rfl, hn⟩
  obtain ⟨n, hn⟩ := hlate.exists
  have hi : ∀ v, branch n v ∈ V := by
    rintro (_ | _ | s)
    · exact hu hh
    · exact hu (ho.1 _ (hn 1) (tip (some n)) le_rfl)
    exact hu (hn s)
  have hs : Subsingleton (FundamentalGroup (TwoTops Label) a) := by
    apply LocalHomotopy.subsingleton_of_loops
    intro p
    exact LocalHomotopy.contract_section ⟨branch n, continuous_branch n⟩
      ⟨collapse n, continuous_collapse n⟩ (retract n) a V hc p (fun _ ↦ hi _)
  obtain ⟨f, hf⟩ := TwoTops.quotient (G := Label)
  exact not_subsingleton Label hf.subsingleton

end TopologyByExample.ScottCircles

end

end _Consolidated_004
