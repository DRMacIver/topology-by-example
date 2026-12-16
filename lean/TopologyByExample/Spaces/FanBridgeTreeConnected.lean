/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanBridgeTree

/-!
# Connectivity of the tree of converging families of punctured fans

The foot of each fan has the same clopen label as its attachment point.
Convergence of the feet transfers every test for sequential continuity
to the labels on cube vertices. The binary extension theorem then gives
connectivity even after the removal of countably many root branches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.SequentialBridge TopologyByExample.BiconnectedBridge
open TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample.FanBridgeTree

variable {ι : Type} [FanTests.System ι]

local notation "Model" => MetricTree ι
local notation "Trial" => TrialOf ι

instance : Nontrivial FanBridgeTree := by
  obtain ⟨i, -⟩ := ultra.nonempty_of_mem univ_mem
  exact ⟨apex i, child (apex i) ⟨shift i centre, shift_bad _ _⟩, by simp⟩

/-- An attached fan including its attachment point. -/
def fan (w : Model) (s : Trial) (j : Option ℕ) (z : Z) : Model := by
  classical
  exact if h : z = q then target w s j else port w s j ⟨z, h⟩

/-- The upper mark of each fan is its target vertex. -/
@[simp] theorem fan_q (w : Model) (s : Trial) (j : Option ℕ) :
    fan w s j q = target w s j := dite_eq_left rfl

/-- The foot lies in the corresponding block. -/
@[simp] theorem fan_p (w : Model) (s : Trial) (j : Option ℕ) :
    fan w s j p = port w s j foot := dite_eq_right p_ne_q

/-- Each full fan maps continuously into the tree. -/
theorem continuous_fan (w : Model) (s : Trial) (j : Option ℕ) :
    Continuous (fan w s j) := by
  apply continuous_def.mpr
  intro U hU
  rw [isOpen_iff_mem_nhds]
  intro z hz
  obtain ⟨V, hv, hs, hg⟩ := isOpen_iff.mp hU _ hz
  by_cases he : z = q
  · subst z
    rw [fan_q] at hv
    obtain ⟨r, hr, ht⟩ := hg.2
    refine mem_of_superset (ball_mem_nhds q hr) fun y hy ↦ ?_
    rw [mem_preimage]
    apply hs
    unfold fan
    split
    · exact hv
    · exact ht w s j hv _ hy
  have hopen : IsOpen (Subtype.val '' (port w s j ⁻¹' V)) :=
    (isOpen_ne (x := q)).isOpenMap_subtypeVal _ (hg.1.1 w s j)
  have hv' : z ∈ Subtype.val '' (port w s j ⁻¹' V) :=
    ⟨⟨z, he⟩, by simpa only [mem_preimage, fan, dite_eq_right he] using hv, rfl⟩
  refine mem_of_superset (hopen.mem_nhds hv') ?_
  rintro _ ⟨t, ht, rfl⟩
  rw [mem_preimage]
  apply hs
  rw [fan, dite_eq_right t.property]
  exact ht

/-- The feet over the finite indices converge to the foot over the limit. -/
theorem tendsto_foot (w : Model) (s : Trial) :
    Tendsto (fun n : ℕ ↦ port w s (some n) foot) atTop (𝓝 (port w s none foot)) := by
  apply _root_.tendsto_nhds.mpr
  intro U ho hx
  obtain ⟨V, hv, hsub, hg⟩ := isOpen_iff.mp ho _ hx
  obtain ⟨r, hr, hr'⟩ := hg.1.2 w s hv
  exact hr'.mono fun _ hn ↦ hsub (hn foot (mem_ball_self hr))

/-- The tested targets inherit convergence for binary labels. -/
theorem tendsto_label {S : Set Model} (w : Model) (s : Trial)
    (hport : ∀ j t, port w s j t ∈ S) (ht : ∀ j, target w s j ∈ S)
    {f : S → Bool} (hf : Continuous f) :
    Tendsto (fun n : ℕ ↦ f ⟨target w s (some n), ht _⟩) atTop
      (𝓝 (f ⟨target w s none, ht _⟩)) := by
  let t (j : Option ℕ) : S := ⟨port w s j foot, hport j foot⟩
  have he (j) : f ⟨target w s j, ht j⟩ = f (t j) := by
    have hi (z : Z) : fan w s j z ∈ S := by
      unfold fan
      split
      · exact ht j
      · exact hport _ _
    let r (z : Z) : S := ⟨fan w s j z, hi z⟩
    have hr : Continuous r := (continuous_fan _ _ _).subtype_mk _
    have hV := (isClopen_discrete ({f (r p)} : Set Bool)).preimage (hf.comp hr)
    have he' : f (r q) = f (r p) :=
      KnasterKuratowski.mem_of_isClopen hV (a := p) (b := q) rfl rfl
    rwa [show r q = ⟨target w s j, ht j⟩ from Subtype.ext (fan_q _ _ _),
      show r p = t j from Subtype.ext (fan_p _ _ _)] at he'
  have ht' : Tendsto (fun n : ℕ ↦ t (some n)) atTop (𝓝 (t none)) :=
    tendsto_subtype_rng.mpr (tendsto_foot _ _)
  simp only [he]
  exact hf.seqContinuous ht'

theorem at_origin (w : Model) : point w FanTests.origin = w := by
  simp [point, FanTests.origin_good, FanTests.evalAt_ne]

theorem at_evalAt (w : Model) (i : ι) : point w (FanTests.evalAt i) = apex i := by
  have h : ∃ j, FanTests.evalAt j = FanTests.evalAt i := ⟨i, rfl⟩
  simp only [point, dite_eq_right (FanTests.evalAt_good i), dite_eq_left h]
  exact congrArg apex (FanTests.evalAt_inj h.choose_spec)

private theorem at_centre (w : FanBridgeTree) : point w centre = w := at_origin w

private theorem at_mark (w : FanBridgeTree) (i : I) : point w (mark i) = apex i :=
  at_evalAt w i

/-- A set closed under children and ports that contains almost all apexes is connected. -/
theorem connected_descendants {S : Set FanBridgeTree}
    (hs : ∀ w ∈ S, ∀ z, child w z ∈ S)
    (hp : ∀ w ∈ S, ∀ s j t, port w s j t ∈ S)
    (ha : {i | apex i ∈ S} ∈ ultra) : IsPreconnected S := by
  rw [isPreconnected_iff_preconnectedSpace]
  have visit {V : Set S} (hv : IsClopen V) (w : S) (hw : w ∈ V) :
      {i | ∃ hi : apex i ∈ S, (⟨apex i, hi⟩ : S) ∈ V} ∈ ultra := by
    let T := {x | SequentialBridgeTree.Used x ∧ point w.val x ∈ S}
    have hT : {x | Bad x} ⊆ T := by
      intro x hx
      refine ⟨Or.inr (Or.inr hx), ?_⟩
      rw [point, dite_eq_left (show FanTests.Defect x from hx)]
      exact hs _ w.property _
    let r (x : T) : S := ⟨point w.val x.val, x.property.2⟩
    let f := V.boolIndicator ∘ r
    have hf (u : ℕ → T) (x : T) (hu : ∀ n, Bad (u n).val)
        (ht : Tendsto u atTop (𝓝 x)) : Tendsto (f ∘ u) atTop (𝓝 (f x)) := by
      let s : Test := ⟨fun n ↦ (u n).val, x.val, hu, x.property.1, tendsto_subtype_rng.mp ht⟩
      have htar (j) : target w.val s j ∈ S := by
        cases j with
        | none => exact x.property.2
        | some n => exact (u n).property.2
      exact tendsto_label w.val s (hp _ w.property s) htar
        ((continuous_boolIndicator_iff_isClopen _).mpr hv)
    obtain ⟨g, hg, he⟩ :=
      exists_continuous_extension_of_bad continuous_of_seqContinuous_cube hT hf
    have hc : centre ∈ T := ⟨Or.inl rfl, by rw [at_centre]; exact w.property⟩
    have hgc : g centre = true := by
      rw [he ⟨centre, hc⟩]
      exact (V.mem_iff_boolIndicator _).mp (show r ⟨centre, hc⟩ ∈ V by
        rwa [show r ⟨centre, hc⟩ = w from Subtype.ext (at_centre _)])
    have hh : {i | g (mark i) = true} ∈ ultra :=
      ((hg.tendsto _).comp tendsto_mark) (isOpen_discrete ({true} : Set Bool) |>.mem_nhds hgc)
    refine mem_of_superset (ultra.inter_mem ha hh) ?_
    rintro i ⟨hi, hgi⟩
    have hi' : mark i ∈ T := ⟨Or.inr (Or.inl ⟨i, rfl⟩), by rw [at_mark]; exact hi⟩
    refine ⟨hi, (V.mem_iff_boolIndicator _).mpr ?_⟩
    have hr : r ⟨mark i, hi'⟩ = ⟨apex i, hi⟩ := Subtype.ext (at_mark _ _)
    rw [← hr]
    exact (he ⟨mark i, hi'⟩).symm.trans hgi
  apply preconnectedSpace_iff_clopen.mpr
  intro V hv
  by_contra! hn
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨i, ⟨_, hi⟩, ⟨_, hi'⟩⟩ := ultra.nonempty_of_mem
    (ultra.inter_mem (visit hv x hx) (visit hv.compl y hy))
  exact hi' hi

instance : ConnectedSpace FanBridgeTree where
  toPreconnectedSpace :=
    ⟨connected_descendants (fun _ _ _ ↦ trivial) (fun _ _ _ _ _ ↦ trivial) univ_mem⟩
  toNonempty := inferInstance

/-- The apex at the root of the branch containing a vertex. -/
def root : Model → ι
  | apex i => i
  | child w _ => root w
  | port w _ _ _ => root w

/-- Removing the branches of countably many roots leaves a connected subspace
containing at least two points. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet FanBridgeTree := by
  rintro ⟨D, hc, hd⟩
  let J := (root '' D)ᶜ
  let S := root ⁻¹' J
  have hJ : J ∈ ultra := mem_ultra_of_countable_compl (by simpa [J] using hc.image root)
  have hs : IsPreconnected S :=
    connected_descendants (fun _ h _ ↦ h) (fun _ h _ _ _ ↦ h) hJ
  have hsub : S ⊆ Dᶜ := fun _ hx h ↦ hx (mem_image_of_mem _ h)
  have hinj : Function.Injective (apex (ι := I)) := fun _ _ he ↦ by cases he; rfl
  exact notMem_ultra_of_countable (Set.Subsingleton.countable
    (show J.Subsingleton from fun _ hi _ hj ↦ hinj (hd S hsub hs hi hj))) hJ

end TopologyByExample.FanBridgeTree
