/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.EscapingFans
public import TopologyByExample.OpenProblems.Resolved.ClopenErdos
import TopologyByExample.Theorems.PolishBaseEmbedding

/-!
# Totally separated markers

Use two nested families of clopen levels. Within each outer level, the
inner levels are copies of complete Erdős space times Cantor space. A
neighbourhood of the inner tip includes a far part of each late inner
level. If clopen, it contains those entire levels by unboundedness.

The outer tip instead sees the origins of all inner levels on late outer
levels. A clopen neighbourhood of the outer tip must therefore contain
all the corresponding inner tips. These tips stay outside a fixed
ordinary neighbourhood. Giving the tips on each outer level the topology
of `Code m` lets us recover `m` from clopen convergence alone.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.ClopenTree

open Fan

private theorem ts_prod {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TotallySeparatedSpace A] [TotallySeparatedSpace B] : TotallySeparatedSpace (A × B) := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ ?_
  by_cases h : x.1 = y.1
  · obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated
      (show x.2 ≠ y.2 from fun h' ↦ hxy (Prod.ext h h'))
    exact ⟨_, hu.preimage continuous_snd, hx, hy⟩
  obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated h
  exact ⟨_, hu.preimage continuous_fst, hx, hy⟩

private theorem detects_prod {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    {x : A} {y : B} (hx : Detects x) (hy : Detects y) : Detects (x, y) := by
  intro I l _ f hf
  exact (hx l _ (hf.map continuous_fst)).prodMk_nhds (hy l _ (hf.map continuous_snd))

theorem detects_zero {A : Type} [TopologicalSpace A] [ZeroDimensionalSpace A] (x : A) :
    Detects x := by
  intro I l _ f hf U hu
  obtain ⟨V, hv, hx, hsub⟩ := isTopologicalBasis_isClopen.mem_nhds_iff.mp hu
  exact (hf V hv hx).mono fun _ h ↦ hsub h

/-- The complete Erdős space with a Cantor coordinate. -/
abbrev Sheet := CompleteErdosSpace × (ℕ → Bool)

instance : Inhabited Sheet := ⟨0, fun _ ↦ false⟩

/-- The radius on a sheet of the inner fan. -/
def inner (u : Sheet) := height u.1

/-- The inner fan of sheets. -/
abbrev Stack := Fan inner

/-- The radius of a coded point in an outer level. -/
def outer (m : ℕ) (u : Stack × Code m) := 1 - radius u.1

/-- The marker with a code of rank m at each endpoint level. -/
abbrev Piece (m : ℕ) := Fan (outer m)

theorem inner_cont : Continuous inner := height_cont.comp continuous_fst

theorem outer_cont (m : ℕ) : Continuous (outer m) :=
  continuous_const.sub (radius_cont.comp continuous_fst)

private theorem polish_plane (Y : Type) [TopologicalSpace Y] [PolishSpace Y] :
    PolishSpace (Plane Y) := by
  have : PolishSpace (Y ⊕ Unit) := {}
  have : PolishSpace (ℕ → Y ⊕ Unit) := {}
  exact {}

/-- Codes have a clopen basis obtained by restricting Cantor cylinders. -/
instance (m : ℕ) : ZeroDimensionalSpace (Code m) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hx ho ↦ ?_
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨W, hw, hxw, hs⟩ := exists_isClopen_mem_of_isOpen hv (show x.val ∈ V from hx)
  exact ⟨_, hw.preimage continuous_subtypeVal, hxw, fun _ h ↦ hs h⟩

instance : PolishSpace Stack := by
  have : PolishSpace Sheet := {}
  have hplane := polish_plane Sheet
  exact (records_gdelta inner_cont).polishSpace

instance (m : ℕ) : PolishSpace (Piece m) := by
  have : PolishSpace (Stack × Code m) := {}
  have hplane := polish_plane (Stack × Code m)
  exact (records_gdelta (outer_cont m)).polishSpace

instance (m : ℕ) : TotallySeparatedSpace (Piece m) := by
  have : TotallySeparatedSpace Sheet := ts_prod
  have : TotallySeparatedSpace (Stack × Code m) := ts_prod
  infer_instance

/-- Every clopen neighbourhood of an inner tip contains every sufficiently
late inner level, by unboundedness on each complete Erdős slice. -/
private theorem full_levels {U : Set Stack} (hu : IsClopen U) (ht : tip inner ∈ U) :
    ∀ᶠ k in atTop, ∀ y, item inner k y ∈ U := by
  obtain ⟨K, V, hv, hs⟩ := band (hu.2.mem_nhds ht)
  filter_upwards [eventually_ge_atTop K] with k hk
  rintro ⟨x, c⟩
  by_contra h
  have hc : Continuous fun y : CompleteErdosSpace ↦ item inner k (y, c) :=
    (item_cont inner_cont k).comp (continuous_id.prodMk continuous_const)
  obtain ⟨y, hy, hy'⟩ := height_small (hu.compl.preimage hc) ⟨x, h⟩ hv
  exact hy (hs k hk (y, c) hy')

private theorem stack_carries (r : ℕ) : Carries (tip inner) r := by
  let f (z : ℕ × Code r) := item inner z.1 (0, z.2.val)
  refine ⟨f, fun n ↦ (item_cont inner_cont n).comp
    (continuous_const.prodMk continuous_subtypeVal), fun n a b h ↦ ?_, ?_, ?_⟩
  · exact Subtype.ext (congrArg Prod.snd ((item_embedding inner_cont n).injective h))
  · intro U hu ht
    exact eventually_rows.mpr ((full_levels hu ht).mono fun k hk a ↦ hk (0, a.val))
  · refine ⟨radius ⁻¹' Iio 1, (isOpen_Iio.preimage radius_cont).mem_nhds
      (show (0 : ℝ) < 1 from zero_lt_one), Eventually.of_forall fun z ↦ ?_⟩
    change ¬ height 0 < 1
    simp

variable {m : ℕ}

/-- The endpoints on the outer levels. -/
def endpoint (w : ℕ × Code m) : Piece m := item (outer m) w.1 (tip inner, w.2)

theorem endpoint_carries (w : ℕ × Code m) (r : ℕ) : Carries (endpoint w) r := by
  let g : Stack → Stack × Code m := fun s ↦ (s, w.2)
  have hg : IsEmbedding g := IsEmbedding.of_leftInverse
    (show LeftInverse Prod.fst g from fun _ ↦ rfl) continuous_fst
      (continuous_id.prodMk continuous_const)
  exact ((stack_carries r).map hg).map (item_embedding (outer_cont m) w.1)

theorem root_carries (m : ℕ) : Carries (tip (outer m)) m := by
  refine ⟨endpoint, fun n ↦ (item_cont (outer_cont m) n).comp
    (continuous_const.prodMk continuous_id), fun n a b h ↦ ?_, ?_, ?_⟩
  · exact congrArg Prod.snd ((item_embedding (outer_cont m) n).injective h)
  · intro U hu ht
    obtain ⟨N, V, hv, hs⟩ := band (hu.2.mem_nhds ht)
    apply eventually_rows.mpr
    filter_upwards [eventually_ge_atTop N] with n hn
    intro a
    by_contra h
    have hc : Continuous fun s : Stack ↦ item (outer m) n (s, a) :=
      (item_cont (outer_cont m) n).comp (continuous_id.prodMk continuous_const)
    obtain ⟨k, hk⟩ := (full_levels (hu.compl.preimage hc) h).exists
    apply hk (0, fun _ ↦ false)
    apply hs n hn
    change 1 - height 0 ∈ V
    simpa using mem_of_mem_nhds hv
  · refine ⟨radius ⁻¹' Iio 1, (isOpen_Iio.preimage radius_cont).mem_nhds
      (show (0 : ℝ) < 1 from zero_lt_one), Eventually.of_forall fun z ↦ ?_⟩
    change ¬ (1 : ℝ) - 0 < 1
    simp

/-- An ordinary point lies on a sheet rather than at a tip. -/
def ordinary (m : ℕ) : Set (Piece m) :=
  {z | ∃ n k y a, z = item (outer m) n (item inner k y, a)}

theorem detect_ordinary {x : Piece m} (hx : x ∈ ordinary m) : Detects x := by
  obtain ⟨n, k, ⟨y, c⟩, a, rfl⟩ := hx
  exact detects_item (outer_cont m) n
    (detects_prod (detects_item inner_cont k
      (detects_prod (detects_erdos y) (detects_zero c))) (detects_zero a))

theorem cases_piece (x : Piece m) :
    x = tip (outer m) ∨ x ∈ range endpoint ∨ x ∈ ordinary m := by
  rcases split_tip x with h | ⟨n, ⟨s, a⟩, rfl⟩
  · exact Or.inl h
  rcases split_tip s with rfl | ⟨k, y, rfl⟩
  · exact Or.inr (Or.inl ⟨(n, a), rfl⟩)
  exact Or.inr (Or.inr ⟨n, k, y, a, rfl⟩)

theorem no_test_of_detects {X : Type} [TopologicalSpace X] {x : X} (hx : Detects x)
    (r : ℕ) : ¬Carries x r := by
  rintro ⟨f, -, -, hf, U, hu, he⟩
  obtain ⟨i, hi, hi'⟩ := (he.and (show ∀ᶠ i in rows r, f i ∈ U from (hx _ _ hf) hu)).exists
  exact hi hi'

set_option maxHeartbeats 600000 in
-- The diagonal clopen test tracks filters through both levels of the dependent marker.
/-- Only endpoints can escape while converging clopenly to the outer tip.
For each unwanted sheet point choose a clopen neighbourhood avoiding a common
band about the origins. Each outer level contains only finitely many chosen
points, so these neighbourhoods can all be cut out by one clopen test. -/
theorem escaping_endpoints {I : Type} {l : Filter I} [l.IsCountablyGenerated]
    {f : I → Piece m} (hf : ClTendsto f l (tip (outer m)))
    {U : Set (Piece m)} (hu : U ∈ 𝓝 (tip (outer m))) (he : ∀ᶠ i in l, f i ∉ U) :
    ∀ᶠ i in l, f i ∈ range endpoint := by
  classical
  obtain ⟨N, V, hv, hsub⟩ := band hu
  have hsmall : ∀ᶠ i in l, ∀ n ∈ Finset.range N, f i ∉ level (outer m) n :=
    (eventually_all_finset _).mpr fun n _ ↦ hf _ (clopen_level _ n).compl (not_not.mpr rfl)
  by_contra h
  have hbad : ∃ᶠ i in l, f i ∉ range endpoint :=
    fun e ↦ h (e.mono fun _ hh ↦ not_not.mp hh)
  obtain ⟨a, ha, hfail⟩ := exists_seq_forall_of_frequently (hbad.and_eventually (he.and hsmall))
  have hor (j : ℕ) : ∃ n k y t, f (a j) = item (outer m) n (item inner k y, t) := by
    rcases cases_piece (f (a j)) with ht | hend | hreg
    · exact ((hfail j).2.1 (ht.symm ▸ mem_of_mem_nhds hu)).elim
    · exact ((hfail j).1 hend).elim
    exact hreg
  choose n k y t hrep using hor
  have hlev (j : ℕ) : f (a j) ∈ level (outer m) (n j) :=
    (hrep j).symm ▸ mem_level.mpr rfl
  have hlarge (j : ℕ) : N ≤ n j := by
    by_contra! hlt
    exact (hfail j).2.2 _ (Finset.mem_range.mpr hlt) (hlev j)
  have hheight (j : ℕ) : 1 - height (y j).1 ∉ V := by
    intro h'
    apply (hfail j).2.1
    rw [hrep j]
    exact hsub _ (hlarge j) _ h'
  obtain ⟨W, hw, hcut⟩ := height_buffer hv
  choose D hd hdy hdw using fun j ↦ hcut _ (hheight j)
  let G (j : ℕ) : Set (Stack × Code m) :=
    Prod.fst ⁻¹' level inner (k j) ∩ (fun z ↦ (view (k j) z.1).1) ⁻¹' D j
  have hg (j : ℕ) : IsClopen (G j) :=
    ((clopen_level _ _).preimage continuous_fst).inter
      ((hd j).preimage (continuous_fst.comp ((view_cont _).comp continuous_fst)))
  have hfin (b : ℕ) : {j | n j = b}.Finite := by
    obtain ⟨K, hk⟩ := eventually_atTop.mp
      (ha.eventually (hf _ (clopen_level _ b).compl (not_not.mpr rfl)))
    refine (finite_Iio K).subset fun j hj ↦ lt_of_not_ge fun he' ↦ hk j he' ?_
    exact (show n j = b from hj) ▸ hlev j
  let B (b : ℕ) := (⋃ j ∈ {j | n j = b}, G j)ᶜ
  have hb (b : ℕ) : IsClopen (B b) := ((hfin b).isClopen_biUnion fun j _ ↦ hg j).compl
  have hbw (b : ℕ) (z : Stack × Code m) (hz : outer m z ∈ W) : z ∈ B b := by
    intro hh
    obtain ⟨j, -, hj, hdj⟩ := mem_iUnion₂.mp hh
    apply hdw j _ hdj
    change 1 - radius z.1 ∈ W at hz
    rw [of_level hj] at hz
    exact hz
  obtain ⟨R, hr, hrt, hr'⟩ := glue hw B hb hbw
  obtain ⟨j, hj⟩ := (ha.eventually (hf _ hr hrt)).exists
  rw [hrep j] at hj
  apply hr' _ _ hj
  exact mem_iUnion₂.mpr ⟨j, rfl, mem_level.mpr rfl, by simpa [view_item] using hdy j⟩

/-- Read off the outer level and code continuously on the endpoint subspace. -/
theorem read_codes {r : ℕ} (f : Code r → Piece m) (hf : Continuous f)
    (hi : Injective f) (he : ∀ a, f a ∈ range endpoint) : r ≤ m := by
  choose g hg using he
  have hc : Continuous g := by
    refine continuous_iff_continuousAt.mpr fun a ↦ ?_
    let n := (g a).1
    have hv : ∀ᶠ b in 𝓝 a, f b ∈ level (outer m) n :=
      (hf.continuousAt.eventually ((clopen_level _ n).2.eventually_mem (by
        rw [← hg a]
        exact mem_level.mpr rfl)))
    have h' : (fun b ↦ (n, (view n (f b)).2)) =ᶠ[𝓝 a] g := by
      filter_upwards [hv] with b hb
      rw [← hg b] at hb ⊢
      have hn : n = (g b).1 := mem_level.mp hb
      simp [endpoint, hn]
    exact ((continuous_const.prodMk (continuous_snd.comp
      ((view_cont n).comp hf))).continuousAt.congr h')
  exact code_le g hc (fun a b h ↦ hi ((hg a).symm.trans ((congrArg endpoint h).trans (hg b))))

theorem root_upper (m r : ℕ) (h : Carries (tip (outer m)) r) : r ≤ m := by
  obtain ⟨f, hc, hi, ht, _, hu, he⟩ := h
  obtain ⟨n, hn⟩ := (eventually_rows.mp (escaping_endpoints ht hu he)).exists
  exact read_codes _ (hc n) (hi n) hn

end TopologyByExample.OpenProblems.Resolved.ClopenTree
