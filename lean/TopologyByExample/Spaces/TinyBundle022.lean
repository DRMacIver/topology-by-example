/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle021
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# `TopologyByExample.Spaces.TinyBundle022`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.FanBridgeTreeConnected
section _Consolidated_001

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

instance : Nontrivial FanBridgeTree := by
  obtain ⟨i, -⟩ := ultra.nonempty_of_mem univ_mem
  exact ⟨apex i, child (apex i) ⟨shift i centre, shift_bad _ _⟩, by simp⟩

/-- An attached fan including its attachment point. -/
def fan (w : FanBridgeTree) (s : Test) (j : Option ℕ) (z : Z) : FanBridgeTree := by
  classical
  exact if h : z = q then target w s j else port w s j ⟨z, h⟩

/-- The upper mark of each fan is its target vertex. -/
@[simp] theorem fan_q (w : FanBridgeTree) (s : Test) (j : Option ℕ) :
    fan w s j q = target w s j := dite_eq_left rfl

/-- The foot lies in the corresponding block. -/
@[simp] theorem fan_p (w : FanBridgeTree) (s : Test) (j : Option ℕ) :
    fan w s j p = port w s j foot := dite_eq_right p_ne_q

/-- Each full fan maps continuously into the tree. -/
theorem continuous_fan (w : FanBridgeTree) (s : Test) (j : Option ℕ) :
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
theorem tendsto_foot (w : FanBridgeTree) (s : Test) :
    Tendsto (fun n : ℕ ↦ port w s (some n) foot) atTop (𝓝 (port w s none foot)) := by
  apply _root_.tendsto_nhds.mpr
  intro U ho hx
  obtain ⟨V, hv, hsub, hg⟩ := isOpen_iff.mp ho _ hx
  obtain ⟨r, hr, hr'⟩ := hg.1.2 w s hv
  exact hr'.mono fun _ hn ↦ hsub (hn foot (mem_ball_self hr))

/-- The tested targets inherit convergence for binary labels. -/
private theorem tendsto_label {S : Set FanBridgeTree} (w : FanBridgeTree) (s : Test)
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

private theorem at_centre (w : FanBridgeTree) : point w centre = w := by
  simp [point, not_bad_centre, mark_ne_centre]

private theorem at_mark (w : FanBridgeTree) (i : I) : point w (mark i) = apex i := by
  have h : ∃ j, mark j = mark i := ⟨i, rfl⟩
  simp only [point, dite_eq_right (not_bad_mark i), dite_eq_left h]
  exact congrArg apex (mark_injective h.choose_spec)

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
      rw [point, dite_eq_left (show Bad x from hx)]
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
def root : FanBridgeTree → I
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
  have hinj : Function.Injective apex := fun _ _ he ↦ by cases he; rfl
  exact notMem_ultra_of_countable (Set.Subsingleton.countable
    (show J.Subsingleton from fun _ hi _ hj ↦ hinj (hd S hsub hs hi hj))) hJ

end TopologyByExample.FanBridgeTree
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.FanBridgeTreeBase
section _Consolidated_002

/-!
# A σ-locally finite base on the tree of fans

Use one shape per block in each layer. Cut the shapes off at distance r from the
attachment point, then expand them by adding the r-balls in all attached rows.
An added point has a unique predecessor, and cannot be a starting point in any
shape of that layer. This makes each layer locally finite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.FanBridgeTree

private inductive Reach (r : ℝ) (U : Set FanBridgeTree) : FanBridgeTree → Prop
  | start {x} (h : x ∈ U) : Reach r U x
  | step {w s j t} (h : Reach r U (target w s j)) (ht : dist t.val q < r) :
      Reach r U (port w s j t)

private def expand (r : ℝ) (U : Set FanBridgeTree) := {x | Reach r U x}

private theorem expand_subset {U V : Set FanBridgeTree} {r t : ℝ} (h : U ⊆ V) (hr : r ≤ t)
    (hv : Thick t V) : expand r U ⊆ V := by
  intro x hx
  induction hx with
  | start ha => exact h ha
  | step _ ht ih => exact hv _ _ _ ih _ (ht.trans_le hr)

private theorem open_expand {U : Set FanBridgeTree} {r : ℝ} (hr : 0 < r)
    (hr' : r < dist p q) (hu : BlockOpen U) : IsOpen (expand r U) := by
  apply Good.isOpen
  refine ⟨⟨?_, ?_⟩, r, hr, fun _ _ _ h _ ht ↦ Reach.step h ht⟩
  · intro w s j
    apply isOpen_iff_forall_mem_open.mpr
    intro t ht
    change Reach r U (port w s j t) at ht
    cases ht with
    | start h =>
      exact ⟨port w s j ⁻¹' U, fun _ ha ↦ Reach.start ha, hu.1 w s j, h⟩
    | step h ht =>
      exact ⟨Subtype.val ⁻¹' ball q r, fun _ ha ↦ Reach.step h ha,
        isOpen_ball.preimage continuous_subtypeVal, ht⟩
  · intro w s hh
    change Reach r U (port w s none foot) at hh
    cases hh with
    | start h =>
      obtain ⟨e, he, ht⟩ := hu.2 w s h
      exact ⟨e, he, ht.mono fun _ hn t h ↦ Reach.start (hn t h)⟩
    | step _ ht => exact (hr'.asymm ht).elim

private def block (w : FanBridgeTree) (s : Test) (B : Option ℕ → Set Tip) :
    Set FanBridgeTree :=
  {x | ∃ j t, t ∈ B j ∧ x = port w s j t}

private theorem block_open {w : FanBridgeTree} {s : Test} {B : Option ℕ → Set Tip}
    (ho : ∀ j, IsOpen (B j))
    (ht : foot ∈ B none → ∃ e > 0, ∀ᶠ n in atTop, ball foot e ⊆ B (some n)) :
    BlockOpen (block w s B) := by
  constructor
  · intro u a j
    by_cases he : u = w ∧ a = s
    · obtain ⟨rfl, rfl⟩ := he
      have h : port u a j ⁻¹' block u a B = B j := by
        ext t
        constructor
        · rintro ⟨j', t', ht, he⟩
          cases he
          exact ht
        · exact fun ht ↦ ⟨j, t, ht, rfl⟩
      rw [h]
      exact ho j
    · have h : port u a j ⁻¹' block w s B = ∅ := by
        apply eq_empty_of_forall_notMem
        rintro t ⟨_, _, _, heq⟩
        cases heq
        exact he ⟨rfl, rfl⟩
      rw [h]
      exact isOpen_empty
  · rintro u a ⟨j, t, hm, h⟩
    cases h
    obtain ⟨e, he, hn⟩ := ht hm
    exact ⟨e, he, hn.mono fun n hn z hz ↦ ⟨some n, z, hn hz, rfl⟩⟩

private def seed (B : Option ℕ → Set Tip) (x : FanBridgeTree) : Set FanBridgeTree :=
  match x with
  | port w s _ _ => block w s B
  | _ => {x}

private theorem seed_open {B : Option ℕ → Set Tip}
    (ho : ∀ j, IsOpen (B j))
    (ht : foot ∈ B none → ∃ e > 0, ∀ᶠ n in atTop, ball foot e ⊆ B (some n))
    (x : FanBridgeTree) : BlockOpen (seed B x) := by
  cases x with
  | port w s j t => exact block_open ho ht
  | apex | child => simp [seed, BlockOpen, preimage]

private theorem seed_eq_of_mem {x y : FanBridgeTree} {B : Option ℕ → Set Tip}
    (h : y ∈ seed B x) : seed B x = seed B y := by
  cases x with
  | port w s j t =>
    obtain ⟨k, z, -, rfl⟩ := h
    rfl
  | apex | child => rw [show y = _ from h]

private theorem seed_far {B : Option ℕ → Set Tip} {r : ℝ}
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q)
    {x w : FanBridgeTree} {s : Test} {j : Option ℕ} {t : Tip}
    (hm : port w s j t ∈ seed B x) : r < dist t.val q := by
  cases x with
  | port w s j t =>
    obtain ⟨_, _, ht, he⟩ := hm
    cases he
    exact h _ _ ht
  | apex | child => cases hm

private theorem backtrack {B : Option ℕ → Set Tip} {r : ℝ}
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q)
    {x w : FanBridgeTree} {s : Test} {j : Option ℕ} {t : Tip}
    (ht : dist t.val q < r) (hm : Reach r (seed B x) (port w s j t)) :
    Reach r (seed B x) (target w s j) := by
  cases hm with
  | start ha => exact (ht.asymm (seed_far h ha)).elim
  | step he _ => exact he

private theorem contact {B : Option ℕ → Set Tip} {r : ℝ}
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q)
    {x y : FanBridgeTree} {V : Set FanBridgeTree} (hy : Reach r V y)
    (hx : Reach r (seed B x) y) : (expand r (seed B x) ∩ V).Nonempty := by
  induction hy with
  | start hv => exact ⟨_, hx, hv⟩
  | step _ ht ih => exact ih (backtrack h ht hx)

private def layer (r : ℝ) (B : Option ℕ → Set Tip) : Set (Set FanBridgeTree) :=
  range (fun x ↦ expand r (seed B x))

private theorem unique_at {B : Option ℕ → Set Tip} {r : ℝ}
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q)
    (z : FanBridgeTree) : {A : layer r B | z ∈ A.val}.Subsingleton := by
  rintro ⟨_, i, rfl⟩ hi ⟨_, j, rfl⟩ hj
  obtain ⟨y, hy, hy'⟩ := contact h (show Reach r (seed B j) z from hj)
    (show Reach r (seed B i) z from hi)
  change Reach r (seed B i) y at hy
  apply Subtype.ext
  change expand r (seed B i) = expand r (seed B j)
  cases hy with
  | start hs => rw [seed_eq_of_mem hs, seed_eq_of_mem hy']
  | step _ ht => exact (ht.asymm (seed_far h hy')).elim

private def far (r : ℝ) : Set Tip := {t | r < dist t.val q}

private theorem open_far (r : ℝ) : IsOpen (far r) :=
  isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)

private def window (r : ℝ) (x : FanBridgeTree) : Set FanBridgeTree :=
  match x with
  | port w s j _ => block w s fun k ↦ {z | k = j ∨ z ∈ far r}
  | _ => {x}

private theorem window_self (r : ℝ) (x : FanBridgeTree) : x ∈ window r x := by
  cases x with
  | port w s j t => exact ⟨j, t, Or.inl rfl, rfl⟩
  | apex | child => rfl

private theorem window_open {r : ℝ} (hr : r < dist p q) (x : FanBridgeTree) :
    BlockOpen (window r x) := by
  cases x with
  | apex | child => simp [window, BlockOpen, preimage]
  | port w s j t =>
    apply block_open
    · intro k
      by_cases he : k = j
      · simp [he]
      · simpa only [he, false_or, ofPred_mem_eq] using open_far r
    · intro _
      obtain ⟨e, he, hsub⟩ := Metric.isOpen_iff.mp (open_far r) foot hr
      exact ⟨e, he, Eventually.of_forall fun _ _ ht ↦ Or.inr (hsub ht)⟩

private def origin : FanBridgeTree → FanBridgeTree
  | port w s j _ => target w s j
  | x => x

/-- A window meets only its own block's expansion and possibly the expansion at the
attachment point of its row. For the limit foot, the window extends across the other
rows far enough from their attachment points to exclude further expansions. -/
private theorem window_contact {B : Option ℕ → Set Tip} {r : ℝ}
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q)
    {x z : FanBridgeTree} (hz : z ∈ expand r (window r x))
    {A : layer r B} (ha : z ∈ A.val) :
    A.val = expand r (seed B x) ∨ origin x ∈ A.val := by
  obtain ⟨_, i, rfl⟩ := A
  obtain ⟨y, hy, hy'⟩ := contact h hz (show Reach r (seed B i) z from ha)
  change Reach r (seed B i) y at hy
  change expand r (seed B i) = expand r (seed B x) ∨ origin x ∈ expand r (seed B i)
  cases x with
  | apex | child => cases hy'; exact Or.inr hy
  | port w s j t =>
    obtain ⟨k, u, hk, rfl⟩ := hy'
    cases hy with
    | start hs => exact Or.inl (by rw [seed_eq_of_mem hs]; rfl)
    | step ha hu =>
      rcases hk with (rfl | hfar)
      · exact Or.inr ha
      · exact (hu.asymm hfar).elim

private theorem layer_locallyFinite {B : Option ℕ → Set Tip} {r : ℝ}
    (hr : 0 < r) (hr' : r < dist p q)
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q) :
    LocallyFinite (fun A : layer r B ↦ A.val) := by
  intro x
  refine ⟨expand r (window r x), (open_expand hr hr' (window_open hr' x)).mem_nhds
    (Reach.start (window_self r x)), ?_⟩
  let F := {A : layer r B | A.val = expand r (seed B x)}
  have hf : F.Subsingleton := fun _ hi _ hj ↦ Subtype.ext (hi.trans hj.symm)
  apply (hf.finite.union (unique_at h (origin x)).finite).subset
  rintro A ⟨z, hz, hz'⟩
  exact window_contact h hz' hz

/-- Single rows, omitting the exceptional foot, and tails including the limit row. -/
private abbrev Shape := Option ℕ ⊕ ℕ

private def zone : Shape → Option ℕ → Set Tip
  | .inl k, none => if k = none then {foot}ᶜ else ∅
  | .inl k, some n => if k = some n then univ else ∅
  | .inr _, none => univ
  | .inr N, some n => if N ≤ n then univ else ∅

private def strip (a : Shape) (V : Set Tip) (r : ℝ) (j : Option ℕ) : Set Tip :=
  (V ∩ far r) ∩ zone a j

private theorem strip_open {V : Set Tip} (hv : IsOpen V)
    (r : ℝ) (a : Shape) (x : FanBridgeTree) : BlockOpen (seed (strip a V r) x) := by
  apply seed_open
  · intro j
    apply (hv.inter (open_far _)).inter
    cases a <;> cases j <;> simp only [zone] <;>
      first | exact isOpen_univ | split <;>
        first | exact isOpen_empty | exact isOpen_univ | exact isClosed_singleton.isOpen_compl
  · rintro ⟨h, hz⟩
    cases a with
    | inl j => cases j <;> simp [zone] at hz
    | inr N =>
      obtain ⟨e, he, hs⟩ := Metric.isOpen_iff.mp (hv.inter (open_far _)) _ h
      refine ⟨e, he, ?_⟩
      filter_upwards [eventually_ge_atTop N] with n hn
      exact fun t ht ↦ ⟨hs ht, by simp [zone, hn]⟩

private theorem choose_strip {b : ℕ → Set Tip} (hb : IsTopologicalBasis (range b))
    {U : Set FanBridgeTree} (hu : BlockOpen U) {w : FanBridgeTree} {s : Test}
    {j : Option ℕ} {t : Tip} (hx : port w s j t ∈ U) {r : ℝ} (hr : r < dist t.val q) :
    ∃ (a : Shape) (m : ℕ), t ∈ strip a (b m) r j ∧ block w s (strip a (b m) r) ⊆ U := by
  by_cases exceptional : j = none ∧ t = foot
  · obtain ⟨rfl, rfl⟩ := exceptional
    obtain ⟨e, he, ht⟩ := hu.2 w s hx
    obtain ⟨N, hn⟩ := eventually_atTop.mp ht
    obtain ⟨_, ⟨m, rfl⟩, hm, hsub⟩ := hb.exists_subset_of_mem_open
      (show foot ∈ (port w s none ⁻¹' U) ∩ ball foot e from ⟨hx, mem_ball_self he⟩)
      ((hu.1 _ _ _).inter isOpen_ball)
    refine ⟨.inr N, m, ⟨⟨hm, hr⟩, mem_univ _⟩, ?_⟩
    rintro _ ⟨k, u, ⟨⟨hu, -⟩, hz⟩, rfl⟩
    cases k with
    | none => exact (hsub hu).1
    | some n =>
      have h : N ≤ n := by
        by_contra h
        simp [zone, h] at hz
      exact hn n h u (hsub hu).2
  · obtain ⟨_, ⟨m, rfl⟩, hm, hsub⟩ := hb.exists_subset_of_mem_open
      (show t ∈ port w s j ⁻¹' U from hx) (hu.1 _ _ _)
    refine ⟨.inl j, m, ⟨⟨hm, hr⟩, ?_⟩, ?_⟩
    · cases j <;> simp_all [zone]
    · rintro _ ⟨k, u, ⟨⟨hu, -⟩, hz⟩, rfl⟩
      have h : j = k := by
        by_contra h
        cases k <;> simp [zone, h] at hz
      subst k
      exact hsub hu

private def radius (n : ℕ) : ℝ := min (dist p q / 2) (1 / (n + 1 : ℝ))

private theorem radius_pos (n : ℕ) : 0 < radius n :=
  lt_min (half_pos (dist_pos.mpr p_ne_q)) (by positivity)

private theorem radius_lt (n : ℕ) : radius n < dist p q :=
  (min_le_left _ _).trans_lt (half_lt_self (dist_pos.mpr p_ne_q))

private theorem radius_small {e : ℝ} (he : 0 < e) : ∃ n, radius n < e := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
  exact ⟨n, (min_le_right _ _).trans_lt hn⟩

private abbrev Params := ℕ × Shape × ℕ

private def startSet (b : ℕ → Set Tip) (k : Params) :=
  strip k.2.1 (b k.2.2) (radius k.1)

private theorem exists_seed {b : ℕ → Set Tip} (hb : IsTopologicalBasis (range b))
    {U : Set FanBridgeTree} (hu : Good U) {x : FanBridgeTree} (hx : x ∈ U) :
    ∃ k : Params, x ∈ expand (radius k.1) (seed (startSet b k) x) ∧
      expand (radius k.1) (seed (startSet b k) x) ⊆ U := by
  obtain ⟨e, he, hth⟩ := hu.2
  obtain ⟨n, hn⟩ := radius_small he
  cases x with
  | apex | child =>
    refine ⟨⟨n, .inr 0, 0⟩, Reach.start rfl, expand_subset ?_ hn.le hth⟩
    exact singleton_subset_iff.mpr hx
  | port w s j t =>
    obtain ⟨k, hk⟩ := radius_small (lt_min he (dist_pos.mpr t.property))
    obtain ⟨a, m, ht, hsub⟩ := choose_strip hb hu.1 hx (lt_min_iff.mp hk).2
    exact ⟨⟨k, a, m⟩, Reach.start ⟨j, t, ht, rfl⟩,
      expand_subset hsub (lt_min_iff.mp hk).1.le hth⟩

/-- The uniformly expanded copies of a countable list of block shapes give a
σ-locally finite base. -/
theorem sigmaLocallyFiniteBase : SigmaLocallyFiniteBase FanBridgeTree := by
  obtain ⟨b, hb⟩ := exists_seq_basis Tip
  obtain ⟨f, hf⟩ := exists_surjective_nat Params
  let L (n : ℕ) := layer (radius (f n).1) (startSet b (f n))
  refine ⟨⟨L, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩⟩
  · intro A ha
    obtain ⟨n, x, rfl⟩ := mem_iUnion.mp ha
    exact open_expand (radius_pos _) (radius_lt _)
      (strip_open (hb.isOpen (mem_range_self _)) _ _ x)
  · intro x V hx hv
    obtain ⟨U, hx, hsub, hu⟩ := isOpen_iff.mp hv x hx
    obtain ⟨k, hm, hs⟩ := exists_seed hb hu hx
    obtain ⟨n, rfl⟩ := hf k
    exact ⟨_, mem_iUnion.mpr ⟨n, x, rfl⟩, hm, hs.trans hsub⟩
  · intro n
    exact layer_locallyFinite (radius_pos _) (radius_lt _) fun _ _ hm ↦ hm.1.2

end TopologyByExample.FanBridgeTree
end

end _Consolidated_002
