/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsTower
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

/-!
# A compact subspace of uncountable tightness under diamond

A bounded ultrafilter of columns has a least bounding level. Its address limit
at that level represents its limit in the pointwise function space. Unbounded
ultrafilters converge to zero, which no countable family of columns approaches.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DiamondCp

open Filter OrdinalCombinatorics

attribute [local instance] levelOrderBot

variable {G : System}

/-- Real values of the Boolean rows. -/
def bit (v : Bool) : ℝ := if v then 1 else 0

private theorem bit_inj : Injective bit := by
  intro x y
  cases x <;> cases y <;> simp [bit]

/-- A column viewed as a continuous function on the space of rows. -/
def col (G : System) (x : Col) : CpSpace (space G) :=
  ⟨fun y ↦ bit (y.val x), (continuous_of_discreteTopology (f := bit)).comp
    ((continuous_apply x).comp continuous_subtypeVal)⟩

/-- The extra point, the constant zero function. -/
def zeroPt (G : System) : CpSpace (space G) := ⟨fun _ ↦ 0, continuous_const⟩

/-- The columns with the constant zero function adjoined. -/
def K (G : System) : Set (CpSpace (space G)) := insert (zeroPt G) (range (col G))

/-- Observations of one bit, with a choice of sign. -/
def observe (n : ℕ) (v : Bool) : Test :=
  ⟨fun s ↦ decide (s n = v),
    (continuous_of_discreteTopology (f := fun u ↦ decide (u = v))).comp (continuous_apply n),
    by
      intro b
      cases b
      · exact ⟨fun _ ↦ !v, by cases v <;> rfl⟩
      · exact ⟨fun _ ↦ v, by simp⟩⟩

/-- Test an address through level a, taking value zero higher up. -/
def Tower.row (h : Tower G) (a : Level) (t : Test) : space G := by
  refine ⟨cut a (t.val ∘ G a), mem_iUnion.mpr ⟨a, cut_mem fun c hc ↦ ?_⟩⟩
  rcases hc.lt_or_eq with hl | rfl
  · exact (h.fits a c hl).test t
  exact ⟨t, ⊥, (bot_le : ⊥ ≤ c).lt_or_eq.imp_right Eq.symm, fun _ _ _ ↦ rfl⟩

/-- The initial levels are detected by two complementary evaluations. -/
theorem Tower.detect (h : Tower G) (x : Col) (a : Level) :
    x.1 ≤ a ↔ ∃ v, (col G x).val (h.row a (observe 0 v)) = 1 := by
  constructor
  · intro hx
    exact ⟨G a x 0, by simp [col, Tower.row, cut, observe, hx, bit]⟩
  · rintro ⟨v, hv⟩
    by_contra hx
    simp [col, Tower.row, cut, hx, bit] at hv

/-- Columns are distinct. -/
theorem Tower.injective (h : Tower G) : Injective (col G) := by
  rintro ⟨a, s⟩ ⟨b, t⟩ e
  have he (d : Level) : a ≤ d ↔ b ≤ d := (h.detect (a, s) d).trans (by
    rw [e]; exact (h.detect (b, t) d).symm)
  obtain rfl := le_antisymm ((he b).mpr le_rfl) ((he a).mp le_rfl)
  congr 1
  funext n
  have hv := congrArg (fun f : CpSpace (space G) ↦ f.val (h.row a (observe n (t n)))) e
  have hv' := bit_inj hv
  simpa [Tower.row, cut, observe, h.top a (a, s) rfl, h.top a (a, t) rfl] using hv'

private theorem to_zero {α : Type} {l : Filter α} (f : α → Col)
    (hf : ∀ a : Level, ∀ᶠ i in l, a < (f i).1) :
    Tendsto (col G ∘ f) l (𝓝 (zeroPt G)) := by
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro y
  obtain ⟨a, ha⟩ := mem_iUnion.mp y.prop
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [hf a] with i hi
  change (0 : ℝ) = bit (y.val (f i))
  rw [ha.2 _ hi]
  rfl

private theorem col_limit (h : Tower G) (u : Ultrafilter Col) :
    ∃ f ∈ K G, Tendsto (col G) (u : Filter Col) (𝓝 f) := by
  let B := {a : Level | {x : Col | x.1 ≤ a} ∈ u}
  by_cases hb : B.Nonempty
  · let a := wellFounded_lt.min B hb
    have ha : {x : Col | x.1 ≤ a} ∈ (u : Filter Col) := wellFounded_lt.min_mem B hb
    have ht (r : Level) (hr : r < a) : ∀ᶠ x : Col in (u : Filter Col), r < x.1 := by
      have hn : r ∉ B := fun hmem ↦ wellFounded_lt.not_lt_min B hmem hr
      exact mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr
        (show {x : Col | x.1 ≤ r} ∉ u from hn)) fun x hx ↦
          show r < x.1 from lt_of_not_ge hx
    let s := (u.map (G a)).lim
    have hs : Tendsto (G a) (u : Filter Col) (𝓝 s) := Ultrafilter.le_nhds_lim _
    refine ⟨col G (a, s), .inr (mem_range_self _), tendsto_subtype_rng.mpr
      (tendsto_pi_nhds.mpr fun y ↦ ?_)⟩
    change Tendsto (fun x ↦ bit (y.val x)) (u : Filter Col) (𝓝 (bit (y.val (a, s))))
    obtain ⟨d, hd⟩ := mem_iUnion.mp y.prop
    rcases lt_or_ge d a with hl | hl
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [ht d hl] with x hx
      rw [hd.2 _ hx, hd.2 _ hl]
    obtain ⟨t, r, hr, he⟩ := hd.1 a hl
    have hev : ∀ᶠ x : Col in (u : Filter Col), y.val x = t.val (G a x) := by
      rcases hr with hr | hr
      · filter_upwards [ha, ht r hr] with x hx hx' using he x hx (.inl hx')
      · filter_upwards [ha] with x hx using he x hx (.inr (le_antisymm hx (hr.symm ▸ bot_le)))
    rw [he (a, s) le_rfl (.inr rfl), h.top a (a, s) rfl]
    exact (((continuous_of_discreteTopology (f := bit)).comp t.prop.1).continuousAt.tendsto.comp
      hs).congr' (hev.mono fun _ h' ↦ congrArg bit h'.symm)
  · refine ⟨zeroPt G, .inl rfl, to_zero id fun a ↦ ?_⟩
    exact mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr
      (show {x : Col | x.1 ≤ a} ∉ u from fun ha ↦ hb ⟨a, ha⟩)) fun x hx ↦
        show a < x.1 from lt_of_not_ge hx

/-- The pointwise compactness of the column space. -/
theorem Tower.compact (h : Tower G) : IsCompact (K G) := by
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro u hu
  rcases Ultrafilter.union_mem_iff.mp
    (show {zeroPt G} ∪ range (col G) ∈ u from hu) with hz | hc
  · exact ⟨zeroPt G, .inl rfl, fun _ hs ↦ mem_of_superset hz (singleton_subset_iff.mpr
      (mem_of_mem_nhds hs))⟩
  obtain ⟨f, hf, ht⟩ := col_limit h (u.comap h.injective hc)
  refine ⟨f, hf, fun S hS ↦ ?_⟩
  exact mem_of_superset ((u.mem_comap h.injective hc).mp (ht hS)) (image_preimage_subset _ _)

/-- Each evaluation on the compactum is continuous. -/
theorem Tower.cont_eval (y : space G) : Continuous (fun k : K G ↦ k.val.val y) := by
  have hc : Continuous (fun f : CpSpace (space G) ↦ f.val y) :=
    (continuous_apply y).comp continuous_subtypeVal
  exact hc.comp continuous_subtypeVal

/-- A countable subset of columns misses a neighbourhood of zero. -/
theorem Tower.not_tight (h : Tower G) : ¬ CountablyTightSpace (K G) := by
  intro ht
  let e : Col → K G := fun x ↦ ⟨col G x, .inr (mem_range_self _)⟩
  let z : K G := ⟨zeroPt G, .inl rfl⟩
  let f : Level → Col := fun a ↦ (a, fun _ ↦ false)
  have hz : z ∈ closure (range e) :=
    mem_closure_of_tendsto (show Tendsto (e ∘ f) atTop (𝓝 z) from
      tendsto_subtype_rng.mpr (to_zero f fun a ↦ eventually_gt_atTop a))
      (Eventually.of_forall fun i ↦ mem_range_self (f i))
  obtain ⟨C, hC, hc, hzc⟩ := ht.out _ _ hz
  have hinj : Injective e := fun _ _ he ↦ h.injective (congrArg Subtype.val he)
  obtain ⟨a, ha⟩ := exists_bound_of_countable ((hc.preimage hinj).image Prod.fst)
  let D (v : Bool) := {k : K G | k.val.val (h.row a (observe 0 v)) = 1}
  have hd : IsClosed (⋃ v, D v) := isClosed_iUnion_of_finite fun v ↦
    isClosed_eq (Tower.cont_eval (h.row a (observe 0 v))) continuous_const
  have sub : C ⊆ ⋃ v, D v := by
    intro k hk
    obtain ⟨x, rfl⟩ := hC hk
    exact mem_iUnion.mpr ((h.detect x a).mp (le_of_lt (ha (mem_image_of_mem _ hk))))
  obtain ⟨v, hv⟩ := mem_iUnion.mp (closure_minimal sub hd hzc)
  exact zero_ne_one (α := ℝ) hv

/-- Diamond refutes the countable tightness assertion in TBE-OP-0156. -/
theorem op0156 : Diamond →
    ¬ CpTheoryAndFunctionSpaces.CompactSubspaceOfCpLindelofCountableTightness :=
  fun hd hp ↦ by
    obtain ⟨G, h, hl⟩ := exists_tower hd
    exact h.not_tight (hp _ inferInstance hl _ h.compact)

end TopologyByExample.OpenProblems.Resolved.DiamondCp
