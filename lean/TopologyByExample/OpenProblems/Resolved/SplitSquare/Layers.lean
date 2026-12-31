/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitSquare.Probes
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Paracompactness

/-!
# The square of the pointwise function space need not be σ-metacompact

For uncountably many full fibres take the same basic patch and one layer of
a proposed point-finite refinement around the projections. A condensation point
of their first coordinates gives a continuous scalar function with unbounded,
locally constant levels in this patch. Pasting a different projection on each
large level produces a pair of functions belonging to infinitely many members
of the layer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitSquare

noncomputable section

variable {p : Plan} {L : Labels}

private theorem condensation {J E : Type} [Uncountable J] [TopologicalSpace E]
    [LindelofSpace E] (f : J → E) (e : J → Z) (he : Injective e) :
    ∃ x : E, ∀ U ∈ 𝓝 x, ∀ z : Z, ∃ j, f j ∈ U ∧ e j ≠ z := by
  classical
  by_contra! hn
  choose U hu z hz using hn
  obtain ⟨A, ha, hcov⟩ := LindelofSpace.elim_nhds_subcover U hu
  have h : range e ⊆ z '' A := by
    rintro _ ⟨j, rfl⟩
    obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp (show f j ∈ ⋃ x ∈ A, U x by rw [hcov]; trivial)
    exact ⟨x, hx, (hz x j h).symm⟩
  have hu : (univ : Set J).Countable := ((ha.image z).preimage he).mono fun j _ ↦
    show e j ∈ z '' A from h (mem_range_self j)
  exact not_countable (countable_univ_iff.mp hu)

private theorem inside {W : Set (Full p)} (hs : Supported L p) (hw : ¬ W.Countable)
    {B : Set Z} (hb : ∀ w ∈ W, w.val ∈ B) :
    ¬ {w ∈ W | w.val ∈ B ∩ interior (closure (Subtype.val '' W))}.Countable := by
  let P := Subtype.val '' W
  have hd : Dense (frontier (closure P))ᶜ := by
    rw [dense_iff_closure_eq, closure_compl, interior_frontier isClosed_closure, compl_empty]
  obtain ⟨i, hi⟩ := L.tail 1 ((fun y ↦ y 0) ⁻¹' (frontier (closure P))ᶜ)
    (isClosed_frontier.isOpen_compl.preimage (continuous_apply _))
    (hd.preimage (isOpenMap_eval (X := fun _ : Fin 1 ↦ Z) 0))
  have hc : (Iio i).Countable := countable_coe_iff.mp inferInstance
  intro h
  refine hw ((h.union ((hc.image L.r).preimage Subtype.val_injective)).mono ?_)
  intro w hw
  have hwr : w.val ∈ range L.r := by
    by_contra hn
    exact (show (none : Mode) ≠ some .full by simp) ((hs _ hn).symm.trans w.property)
  obtain ⟨j, hj⟩ := hwr
  rcases lt_or_ge j i with hl | hl
  · exact Or.inr ⟨j, hl, hj⟩
  refine Or.inl ⟨hw, hb _ hw, of_not_not fun hn ↦ ?_⟩
  have hh : L.r j ∉ frontier (closure P) :=
    hi (fun _ ↦ j) (injective_of_subsingleton _) (fun _ ↦ hl)
  rw [hj] at hh
  exact hh ⟨subset_closure (subset_closure (mem_image_of_mem _ hw)), hn⟩

private abbrev eval (x : Coord) (g : CpSpace (X p)) := g.val (point p x)

private theorem cont_eval (x : Coord) : Continuous (eval (p := p) x) :=
  (continuous_apply _).comp continuous_subtypeVal

private theorem eval_probe {w : Full p} {z : Z} (hz : z ≠ w.val) (d : C) :
    eval (z, d) (probe w).1 = (direction w.val z).1 := by
  change (view (p w.val) w.val (z, d)).1 = _
  rw [view_ne _ hz, w.property]
  rfl

private theorem scalar [LindelofSpace (CpSpace (X p))] {W : Set (Full p)}
    (hs : Supported L p) (hw : ¬ W.Countable) {B : Set Z} (ho : IsOpen B)
    (hb : ∀ w ∈ W, w.val ∈ B) :
    ∃ t ∈ B ∩ interior (closure (Subtype.val '' W)), ∃ g : CpSpace (X p),
      (∀ a b, eval (t, a) g = eval (t, b) g) ∧
      ∀ z, z ≠ t → ∀ d, eval (z, d) g = (direction t z).1 := by
  let O := B ∩ interior (closure (Subtype.val '' W))
  let A := {w ∈ W | w.val ∈ O}
  have hO : IsOpen O := ho.inter isOpen_interior
  have : LocallyCompactSpace O := hO.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have : LindelofSpace (CpSpace (X p) × O) := Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  have : Uncountable A := by
    rw [← not_countable_iff]
    exact fun h ↦ inside hs hw hb h.to_set
  let f (j : A) : CpSpace (X p) × O :=
    ((probe j.val).1, ⟨j.val.val, j.property.2⟩)
  obtain ⟨⟨g, t⟩, hg⟩ := condensation f (fun j ↦ j.val.val)
    (Subtype.val_injective.comp Subtype.val_injective)
  refine ⟨t.val, t.property, g, fun a b ↦ ?_, fun z hz d ↦ ?_⟩
  · by_contra hn
    have hu : IsOpen {u : CpSpace (X p) | eval (t.val, a) u ≠ eval (t.val, b) u} :=
      isOpen_ne_fun (cont_eval _) (cont_eval _)
    obtain ⟨j, hj, he⟩ := hg _ (prod_mem_nhds (hu.mem_nhds hn) univ_mem) t.val
    exact hj.1 ((eval_probe he.symm a).trans (eval_probe he.symm b).symm)
  by_contra hn
  have hu : IsOpen {u : CpSpace (X p) | eval (z, d) u ≠ (direction t.val z).1} :=
    isOpen_ne_fun (cont_eval _) continuous_const
  obtain ⟨j, ⟨hj, hv⟩, _⟩ := hg _ (prod_mem_nhds (hu.mem_nhds hn)
    (continuous_subtypeVal.continuousAt (x := t) (direction_constant hz.symm))) t.val
  change j.val.val ≠ z ∧ direction z j.val.val = direction z t.val at hv
  apply hj
  rw [show (f j).1 = (probe j.val).1 by rfl, eval_probe hv.1.symm, direction_comm, hv.2,
    direction_comm]


private def pair (f : Square p) (x : X p) : C := (f.1.val x, f.2.val x)

private def agrees (B : Set Z) (w : Full p) (f : Square p) : Prop :=
  (∀ d, pair f (point p (w.val, d)) = d) ∧
    ∃ a : Full p, a.val ∈ B ∧ ∀ x : X p, x.val.1 ∉ B → pair f x = pair (probe a) x

private theorem paste (e : X p → Full p) (he : ∀ x, ∀ᶠ y in 𝓝 x, e y = e x) :
    ∃ f : Square p, ∀ x, pair f x = pair (probe (e x)) x := by
  let F (x : X p) := pair (probe (e x)) x
  have hc : Continuous F := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    have hp : Continuous (pair (probe (e x))) :=
      (probe (e x)).1.property.prodMk (probe (e x)).2.property
    exact hp.continuousAt.congr ((he x).mono fun y hy ↦ by
      unfold F
      rw [hy])
  exact ⟨(⟨_, hc.fst⟩, ⟨_, hc.snd⟩), fun _ ↦ rfl⟩

private theorem local_selector {g : CpSpace (X p)} {t : Z} {m : ℝ}
    (ht : ∀ d, eval (t, d) g < m)
    (he : ∀ z, z ≠ t → ∀ d, eval (z, d) g = (direction t z).1)
    {K : Set Z} [DecidablePred (· ∈ K)] (hk : IsClopen K)
    (u : ℝ → Full p) (a : Full p) :
    let e := fun x : X p ↦ if x.val.1 ∈ K ∧ m < g.val x then u (g.val x) else a
    ∀ x, ∀ᶠ y in 𝓝 x, e y = e x := by
  intro e x
  have hx (y : X p) (hy : y.val.1 ≠ t) : g.val y = (direction t y.val.1).1 := by
    obtain ⟨⟨z, d⟩, rfl⟩ := point_surjective p y
    exact he _ hy _
  by_cases hxt : x.val.1 = t
  · have hl : g.val x < m := by
      obtain ⟨⟨z, d⟩, rfl⟩ := point_surjective p x
      change z = t at hxt
      subst z
      exact ht _
    filter_upwards [g.property.continuousAt (x := x) (gt_mem_nhds hl)] with y hy
    exact (ite_eq_right (show ¬ (y.val.1 ∈ K ∧ m < g.val y)
      from fun h ↦ h.2.not_ge (le_of_lt hy))).trans
      (ite_eq_right (show ¬ (x.val.1 ∈ K ∧ m < g.val x) from fun h ↦ h.2.not_ge hl.le)).symm
  have hp : Continuous fun y : X p ↦ y.val.1 := continuous_subtypeVal.fst
  have hi : ∀ᶠ y in 𝓝 x, y.val.1 ∈ K ↔ x.val.1 ∈ K := by
    by_cases h : x.val.1 ∈ K
    · exact ((hp.tendsto x).eventually (hk.isOpen.eventually_mem h)).mono fun _ hy ↦
        iff_of_true hy h
    exact ((hp.tendsto x).eventually (hk.isClosed.isOpen_compl.eventually_mem h)).mono
      fun _ hy ↦ iff_of_false hy h
  filter_upwards [hi, (hp.tendsto x).eventually (direction_constant hxt)] with y hky hy
  have hg : g.val y = g.val x := (hx y hy.1).trans ((congrArg Prod.fst hy.2).trans
    (hx x hxt).symm)
  simp only [e, hg, hky]

private theorem many [LindelofSpace (CpSpace (X p))] {W : Set (Full p)}
    (hs : Supported L p) (hw : ¬ W.Countable) {B : Set Z} (ho : IsOpen B)
    (hb : ∀ w ∈ W, w.val ∈ B) :
    ∃ f : Square p, ¬ {w ∈ W | agrees B w f}.Finite := by
  classical
  obtain ⟨t, ht, g, hc, he⟩ := scalar hs hw ho hb
  obtain ⟨K, ⟨z, n, rfl⟩, htK, hK⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ ↦ Bool)).exists_subset_of_mem_open ht.1 ho
  let K := PiNat.cylinder z n
  have hk : IsClopen K := by
    refine ⟨?_, PiNat.isOpen_cylinder _ _ _⟩
    rw [show K = _ from PiNat.cylinder_eq_pi z n]
    exact isClosed_set_pi fun _ _ ↦ isClosed_singleton
  let m := eval (t, 0) g + 1
  have hm (d : C) : eval (t, d) g < m := by
    rw [hc d 0]
    exact lt_add_one _
  let v (w : Full p) := eval (w.val, 0) g
  obtain ⟨a, ha⟩ := show W.Nonempty from
    ne_empty_iff_nonempty.mp fun h ↦ hw (h.symm ▸ countable_empty)
  have hu (r : ℝ) : ∃ u : Full p, ∀ w ∈ W, w.val ∈ K → v w = r →
      u ∈ W ∧ u.val ∈ K ∧ v u = r := by
    by_cases h : ∃ w ∈ W, w.val ∈ K ∧ v w = r
    · obtain ⟨w, hh⟩ := h
      exact ⟨w, fun _ _ _ _ ↦ hh⟩
    exact ⟨a, fun w hw hk hv ↦ (h ⟨w, hw, hk, hv⟩).elim⟩
  choose u hu using hu
  let e := fun x : X p ↦ if x.val.1 ∈ K ∧ m < g.val x then u (g.val x) else a
  obtain ⟨f, hf⟩ := paste e (local_selector hm he hk u a)
  have hag (w : Full p) (hw : w.val ∈ K) (hv : m < v w) (heu : u (v w) = w) :
      agrees B w f := by
    have hwt : w.val ≠ t := by
      intro h
      exact hv.not_ge (le_of_lt (show v w < m by unfold v; rw [h]; exact hm 0))
    refine ⟨fun d ↦ ?_, a, hb a ha, fun x hx ↦ ?_⟩
    · have hl : g.val (point p (w.val, d)) = v w :=
        (he _ hwt d).trans (he _ hwt 0).symm
      have hw' : (point p (w.val, d)).val.1 ∈ K := hw
      rw [hf, show e (point p (w.val, d)) = w by simp [e, hw', hl, hv, heu]]
      change view (p w.val) w.val (w.val, d) = _
      rw [view_same, w.property]
      rfl
    rw [hf, show e x = a from ite_eq_right fun h ↦ hx (hK h.1)]
  refine ⟨f, fun hfin ↦ ?_⟩
  obtain ⟨M, hM⟩ := (hfin.image v).bddAbove
  obtain ⟨s, hs, hst, hd⟩ := direction_dense
    (inter_mem (hk.isOpen.mem_nhds htK) (isOpen_interior.mem_nhds ht.2))
    (isOpen_lt (continuous_const (y := max m M)) continuous_fst)
    ⟨(max m M + 1, 0), lt_add_one _⟩
  obtain ⟨w', ⟨hw', hn, hmax⟩, w, hw, rfl⟩ := mem_closure_iff.mp (interior_subset hs.2)
    _ (hk.isOpen.inter (direction_open t {d | max m M < d.1})) ⟨hs.1, hst, hd⟩
  have hlt : max m M < v w := by unfold v; rw [he _ hn]; exact hmax
  obtain ⟨huw, huk, hev⟩ := hu (v w) _ hw hw' rfl
  have hhigh := (le_max_left _ _).trans_lt hlt
  have hag' := hag (u (v w)) huk (hev.symm ▸ hhigh) (by rw [hev])
  apply ((le_max_right _ _).trans_lt hlt).not_ge
  exact hM ⟨_, ⟨huw, hag'⟩, hev⟩


private theorem finite_test {V : Set (CpSpace (X p))} (hv : IsOpen V) {g : CpSpace (X p)}
    (hg : g ∈ V) : ∃ F : Finset (X p), ∀ f : CpSpace (X p),
      (∀ x ∈ F, f.val x = g.val x) → f ∈ V := by
  have h := isTopologicalBasis_subtype (isTopologicalBasis_pi
    (fun _ : X p ↦ isBasis_countableBasis ℝ)) (fun f ↦ Continuous f)
  obtain ⟨_, ⟨_, ⟨U, F, _, rfl⟩, rfl⟩, hF, hs⟩ := h.exists_subset_of_mem_open hg hv
  refine ⟨F, fun f he ↦ hs ?_⟩
  intro x hx
  change f.val x ∈ U x
  rw [he x hx]
  exact hF _ hx

private theorem patch_of_open (w : Full p) {V : Set (Square p)}
    (hv : IsOpen V) (hw : probe w ∈ V) :
    ∃ B : Basis Z, w.val ∈ B.val ∧ ∀ f, agrees B.val w f → f ∈ V := by
  classical
  obtain ⟨S, T, hs, ht, h₁, h₂, hst⟩ := isOpen_prod_iff.mp hv _ _ hw
  obtain ⟨F, hf⟩ := finite_test hs h₁
  obtain ⟨G, hg⟩ := finite_test ht h₂
  have hu : ∀ᶠ z in 𝓝 w.val, ∀ x ∈ F ∪ G, x.val.1 ≠ w.val →
      z ≠ x.val.1 ∧ direction x.val.1 z = direction x.val.1 w.val := by
    refine (eventually_all_finset _).mpr fun x _ ↦ ?_
    by_cases h : x.val.1 = w.val
    · exact Eventually.of_forall fun _ hn ↦ (hn h).elim
    exact (direction_constant (Ne.symm h)).mono fun _ h _ ↦ h
  obtain ⟨B, hb, hw, hu⟩ := (isBasis_countableBasis Z).mem_nhds_iff.mp hu
  refine ⟨⟨B, hb⟩, hw, ?_⟩
  rintro f ⟨he, a, ha, he'⟩
  have heq (x : X p) (hx : x ∈ F ∪ G) : pair f x = pair (probe w) x := by
    obtain ⟨⟨z, d⟩, rfl⟩ := point_surjective p x
    by_cases hz : z = w.val
    · subst z
      rw [he]
      change d = view (p w.val) w.val (w.val, d)
      rw [view_same, w.property]
      rfl
    have hn : z ∉ B := fun h ↦ (hu h _ hx hz).1 rfl
    rw [he' _ hn]
    have hza : a.val ≠ z ∧ direction z a.val = direction z w.val := hu ha _ hx hz
    change view (p a.val) a.val (z, d) = view (p w.val) w.val (z, d)
    rw [view_ne _ hza.1.symm, view_ne _ hz, a.property, w.property, direction_comm a.val z,
      hza.2, direction_comm z]
  exact hst ⟨hf _ fun x hx ↦ congrArg Prod.fst (heq x (Finset.mem_union_left _ hx)),
    hg _ fun x hx ↦ congrArg Prod.snd (heq x (Finset.mem_union_right _ hx))⟩

/-- The uncountable closed discrete family of probes has no σ-point-finite
open expansion. -/
public theorem not_sigma [LindelofSpace (CpSpace (X p))] (hs : Supported L p)
    (hp : ¬ {t | p t = some .full}.Countable) : ¬ SigmaMetacompact (Square p) := by
  classical
  intro h
  let A := {U : Set (Square p) | IsOpen U ∧ ∀ w u : Full p,
    probe w ∈ U → probe u ∈ U → w = u}
  have hc : ⋃₀ A = univ := by
    refine eq_univ_of_forall fun f ↦ ?_
    let D := {w : Full p | probe w ≠ f}
    refine ⟨(probe '' D)ᶜ, ⟨(probe_closed D).isOpen_compl, fun w u hw hu ↦ ?_⟩, ?_⟩
    · have he (v : Full p) (hv : probe v ∈ (probe '' D)ᶜ) : probe v = f :=
        of_not_not fun h ↦ hv ⟨v, h, rfl⟩
      exact probe_injective p ((he w hw).trans (he u hu).symm)
    exact fun ⟨w, hw, he⟩ ↦ hw he
  obtain ⟨R, hr, hR⟩ := h A (fun _ hu ↦ hu.1) hc
  have hsel (w : Full p) : ∃ n U, U ∈ R n ∧ probe w ∈ U :=
    mem_iUnion.mp (show probe w ∈ ⋃ n, ⋃₀ R n from hR.symm ▸ mem_univ _)
  choose n U hn hu using hsel
  have hi : Injective U := by
    intro w v he
    obtain ⟨V, hv, hsub⟩ := ((hr _).1 _ (hn w)).2
    exact hv.2 w v (hsub (hu w)) (hsub (by rw [he]; exact hu v))
  choose B hb hf using fun w ↦ patch_of_open w ((hr _).1 _ (hn w)).1 (hu w)
  let key (w : Full p) := (n w, B w)
  obtain ⟨k, hw⟩ : ∃ k, ¬ {w | key w = k}.Countable := by
    by_contra! hk
    have hc : (univ : Set (Full p)).Countable :=
      (countable_iUnion hk).mono fun w _ ↦ mem_iUnion.mpr ⟨key w, rfl⟩
    exact hp (countable_univ_iff.mp hc).to_set
  obtain ⟨f, hmany⟩ := many hs hw (isOpen_of_mem_countableBasis k.2.property)
    (fun w he ↦ by rw [← show key w = k from he]; exact hb w)
  refine hmany ((((hr k.1).2 f).preimage hi.injOn).subset ?_)
  rintro w ⟨hw, h⟩
  change key w = k at hw
  subst k
  exact ⟨hn w, hf w _ h⟩

private theorem sigma_of_meta (Y : Type) [TopologicalSpace Y] [MetacompactSpace Y] :
    SigmaMetacompact Y := by
  intro U hu hc
  obtain ⟨V, hv, he, hf, hsub⟩ := MetacompactSpace.pointFinite_refinement U hu hc
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨fun v h ↦ ⟨hv v h, hsub v h⟩, fun x ↦ ?_⟩, ?_⟩
  · exact ((hf x).image Subtype.val).subset fun v h ↦ ⟨⟨v, h.1⟩, h.2, rfl⟩
  exact (iUnion_const (ι := ℕ) (⋃₀ V)).trans he

open OrdinalCombinatorics TkachukCpOpenProblems CpTheoryAndFunctionSpaces

/-- Under diamond the square of a Lindelöf pointwise function space may fail
to be σ-metacompact. -/
public theorem not_op3909 (hd : Diamond) : ¬ CpLindelofSquareSigmaMetacompact := by
  obtain ⟨p, ⟨L, hs⟩, hp, hl⟩ := resolution hd
  exact fun h ↦ not_sigma hs hp (h (X p) inferInstance hl)

/-- The same example refutes σ-metacompactness of squares under the weaker premise. -/
public theorem not_op4398 (hd : Diamond) : ¬ CpSigmaMetacompactSquareSigmaMetacompact := by
  intro h
  apply not_op3909 hd
  intro Y _ hy hl
  have : T35Space (CpSpace Y) := inferInstanceAs (T35Space {f : Y → ℝ // Continuous f})
  have : ParacompactSpace (CpSpace Y) := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact h Y hy (sigma_of_meta _)

/-- Even metacompactness of the square can fail under the Lindelöf hypothesis. -/
public theorem not_op2274 (hd : Diamond) : ¬ CpLindelofSquareMetacompact := by
  intro h
  apply not_op3909 hd
  intro Y _ hy hl
  have := h Y hy hl
  exact sigma_of_meta _

/-- Metacompactness of pointwise function spaces need not pass to squares. -/
public theorem not_op3109 (hd : Diamond) : ¬ CpMetacompactSquareMetacompact := by
  intro h
  apply not_op2274 hd
  intro Y _ hy hl
  have : T35Space (CpSpace Y) := inferInstanceAs (T35Space {f : Y → ℝ // Continuous f})
  have : ParacompactSpace (CpSpace Y) := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact h Y hy inferInstance

end

end TopologyByExample.OpenProblems.Resolved.SplitSquare
