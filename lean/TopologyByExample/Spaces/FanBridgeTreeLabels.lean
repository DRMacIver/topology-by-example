/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle022
public import TopologyByExample.Spaces.FanTestsLabels
public import TopologyByExample.Spaces.SequentialBridgeTreeLabels

/-!
# Separating vertices after deleting a large family of apexes

Labels propagate down the tree using coordinate projections on the cube. To distinguish
individual points in an auxiliary fan we can also use its identity map, since the fan
without its apex is totally disconnected.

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

private abbrev Flags := Model → Trial → Option ℕ → Prop
private abbrev Rules := Model → Z → (Set ι → Bool) → Z

local notation "Flag" => Flags (ι := ι)
local notation "Rule" => Rules (ι := ι)

private def read (a : ι → Z) (g : Rule) (F : Flag) : Model → Z := by
  classical
  exact fun x ↦ x.rec a (fun w z b ↦ g w b z.val)
    (fun w s j t b ↦ if F w s j then t.val else g w b (s.atIndex j))

private theorem at_port (a : ι → Z) (g : Rule) (F : Flag)
    (w : Model) (s : Trial) (j : Option ℕ) (t : Tip) [Decidable (F w s j)] :
    read a g F (port w s j t) =
      if F w s j then t.val else g w (read a g F w) (s.atIndex j) := by
  by_cases h : F w s j <;> simp [read, h]

private theorem port_safe {w : Model} {s : Trial} {j : Option ℕ} {t : Tip} {D : Set ι} :
    port w s j t ∈ (apex '' D)ᶜ := by
  rintro ⟨i, _, he⟩
  cases he

theorem open_domain (D : Set ι) : IsOpen (apex '' D)ᶜ := by
  apply Good.isOpen
  refine ⟨⟨?_, fun _ _ _ ↦ ⟨1, one_pos, Eventually.of_forall
    fun _ _ _ ↦ port_safe⟩⟩, 1, one_pos, fun _ _ _ _ _ _ ↦ port_safe⟩
  intro w s j
  rw [eq_univ_of_forall (s := port w s j ⁻¹' (apex '' D)ᶜ) (fun _ ↦ port_safe)]
  exact isOpen_univ

private theorem continuous_read {D : Set ι} {a : ι → Z} {g : Rule} {F : Flag}
    (hg : ∀ w b, Continuous (g w b)) (hc : ∀ w b, g w b FanTests.origin = b)
    (hm : ∀ w b, ∀ i ∉ D, g w b (FanTests.evalAt i) = a i)
    (he : ∀ w s, ∀ᶠ n in atTop, F w s (some n) ↔ F w s none)
    (hq : ∀ w s j, F w s j → g w (read a g F w) (s.atIndex j) = q) :
    ContinuousOn (read a g F) (apex '' D)ᶜ := by
  classical
  apply (continuousOn_open_iff (open_domain _)).mpr
  intro V hv
  apply Good.isOpen
  let f := read a g F
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro w s j
    have h : Continuous (f ∘ port w s j) := by
      by_cases hF : F w s j
      · simpa only [Function.comp_def, f, at_port, ite_eq_left hF] using
          (continuous_subtypeVal : Continuous fun t : Tip ↦ t.val)
      simp only [Function.comp_def, f, at_port, ite_eq_right hF]
      exact continuous_const
    convert hv.preimage h using 1
    ext t
    exact and_iff_right port_safe
  · intro w s h
    have hh : f (port w s none foot) ∈ V := h.2
    rw [show f = read a g F from rfl, at_port] at hh
    by_cases hF : F w s none
    · rw [ite_eq_left hF] at hh
      obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.mp (hv.preimage
        (continuous_subtypeVal : Continuous fun t : Tip ↦ t.val)) foot hh
      refine ⟨r, hr, ?_⟩
      filter_upwards [he w s] with n hn
      intro t ht
      refine ⟨port_safe, ?_⟩
      change read a g F _ ∈ V
      rw [at_port, ite_eq_left (hn.mpr hF)]
      exact hb ht
    rw [ite_eq_right hF] at hh
    have ht := (hg w (f w)).seqContinuous s.conv
    refine ⟨1, one_pos, ?_⟩
    filter_upwards [he w s, ht.eventually (hv.mem_nhds hh)] with n hn hmem
    intro t _
    refine ⟨port_safe, ?_⟩
    change read a g F _ ∈ V
    rw [at_port, ite_eq_right (mt hn.mp hF)]
    exact hmem
  · have hr : ∃ r, 0 < r ∧ (q ∈ V → ball q r ⊆ V) := by
      by_cases h : q ∈ V
      · obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.mp hv q h
        exact ⟨r, hr, fun _ ↦ hb⟩
      exact ⟨1, one_pos, fun h' ↦ (h h').elim⟩
    obtain ⟨r, hr, hb⟩ := hr
    refine ⟨r, hr, ?_⟩
    intro w s j h t ht
    have hx : FanTests.Allowed (s.atIndex j) := by
      cases j with
      | none => exact s.used
      | some n => exact Or.inr (Or.inr (s.bad n))
    have heq : g w (f w) (s.atIndex j) = f (target w s j) := by
      set x := s.atIndex j
      unfold target at *
      change g w (f w) x = f (point w x)
      rcases hx with h | ⟨i, hi⟩ | hbad
      · rw [h, hc]
        simp [point, FanTests.origin_good, FanTests.evalAt_ne]
      · have hex : ∃ k, FanTests.evalAt k = x := ⟨i, hi.symm⟩
        have he' : point w x = apex i := by
          rw [point, dite_eq_right (hi.symm ▸ FanTests.evalAt_good i), dite_eq_left hex,
            FanTests.evalAt_inj (hex.choose_spec.trans hi)]
        have hnd : i ∉ D := fun hid ↦ h.1 ⟨i, hid, he'.symm⟩
        rw [he', hi, hm _ _ i hnd]
        rfl
      rw [point, dite_eq_left hbad]
      rfl
    have hm' : g w (f w) (s.atIndex j) ∈ V := heq.symm ▸ h.2
    refine ⟨port_safe, ?_⟩
    change read a g F _ ∈ V
    rw [at_port]
    split
    · rename_i hF
      exact hb ((hq _ _ _ hF) ▸ hm') ht
    exact hm'

private def inheritValue (D : Set ι) (b : Z) (t : (Set ι → Bool)) : Z :=
  if t D then b else q

omit [FanTests.System ι] in
private theorem inherit_cont (D : Set ι) (b : Z) : Continuous (inheritValue D b) :=
  (continuous_of_discreteTopology (f := fun k : Bool ↦ if k then b else q)).comp
    (continuous_apply D)

private theorem inherit_centre {D : Set ι} (hd : D ∈ (FanTests.system ι)) (b : Z) :
    inheritValue D b FanTests.origin = b := by simp [inheritValue, hd]

omit [FanTests.System ι] in
private theorem inherit_mark {D : Set ι} (i : ι) (hi : i ∉ D) (b : Z) :
    inheritValue D b (FanTests.evalAt i) = q := by simp [inheritValue, hi]

private theorem cut_index (j k : Option ℕ) :
    ∃ J : Option ℕ → Prop, J j ∧ (J k → k = j) ∧
      ∀ᶠ n in atTop, J (some n) ↔ J none := by
  by_cases h : k = j
  · exact ⟨fun _ ↦ True, trivial, fun _ ↦ h, Eventually.of_forall fun _ ↦ Iff.rfl⟩
  cases j with
  | some m =>
    refine ⟨fun i ↦ i = some m, rfl, id, ?_⟩
    filter_upwards [eventually_gt_atTop m] with n hn
    simp [hn.ne']
  | none =>
    obtain ⟨m, rfl⟩ := Option.ne_none_iff_exists'.mp h
    refine ⟨fun i ↦ i ≠ some m, by simp, fun he ↦ (he rfl).elim, ?_⟩
    filter_upwards [eventually_gt_atTop m] with n hn
    simp [hn.ne']

private def index : Model → Option ℕ
  | port _ _ j _ => j
  | _ => none

private theorem separate_port {D : Set ι} (hd : D ∈ (FanTests.system ι))
    (v : Model) (s : Trial) (j : Option ℕ) (t : Tip)
    (y : Model) (hy : rank y ≤ rank (port v s j t)) (hne : port v s j t ≠ y) :
    ∃ f : Model → Z, ContinuousOn f (apex '' D)ᶜ ∧ f (port v s j t) ≠ f y := by
  classical
  obtain ⟨J, hj, hk, hJ⟩ := cut_index j (index y)
  let F : Flag := fun w u k ↦ w = v ∧ u = s ∧ J k
  let g : Rule := fun _ ↦ inheritValue D
  let f := read (fun _ ↦ q) g F
  have small (w : Model) (hw : rank w < rank v + 2) : f w = q := by
    induction w with
    | apex _ => rfl
    | child w z ih =>
      change g w (f w) z.val = q
      simp [g, inheritValue, ih (by simp only [rank] at hw; omega)]
    | port w u k b ih =>
      simp only [rank] at hw
      have hwv : w ≠ v := by rintro rfl; omega
      rw [show f = read (fun _ ↦ q) g F from rfl, at_port]
      change (if F w u k then b.val else g w (f w) _) = q
      simp [F, hwv, g, inheritValue, ih (by omega)]
  have hcont : ContinuousOn f (apex '' D)ᶜ := by
    refine continuous_read (fun _ ↦ inherit_cont D) (fun _ ↦ inherit_centre hd)
      (fun _ b i hi ↦ inherit_mark i hi b) ?_ ?_
    · intro w u
      filter_upwards [hJ] with n hn
      simp only [F, hn]
    · rintro w u k ⟨rfl, -, -⟩
      change inheritValue D (f w) _ = q
      simp [inheritValue, small w (by omega)]
  refine ⟨f, hcont, ?_⟩
  have hft : f (port v s j t) = t.val := by simp [f, at_port, F, hj]
  rw [hft]
  cases y with
  | apex _ => exact t.property
  | child w z =>
    simp only [rank] at hy
    change t.val ≠ g w (f w) z.val
    simpa only [g, inheritValue, small w (by omega), ite_self] using t.property
  | port w u k b =>
    simp only [rank] at hy
    unfold f
    rw [at_port]
    split
    · rintro he
      rename_i hflag
      obtain ⟨rfl, rfl, hjk⟩ := hflag
      have he' : k = j := hk hjk
      exact hne (by rw [he', Subtype.ext he])
    · change t.val ≠ g w (f w) _
      simpa only [g, inheritValue, small w (by omega), ite_self] using t.property

private theorem unflagged {D : Set ι} {a : ι → Z} {g : Rule}
    (hg : ∀ w b, Continuous (g w b)) (hc : ∀ w b, g w b FanTests.origin = b)
    (hm : ∀ w b, ∀ i ∉ D, g w b (FanTests.evalAt i) = a i) :
    ContinuousOn (read a g (fun _ _ _ ↦ False)) (apex '' D)ᶜ :=
  continuous_read hg hc hm (fun _ _ ↦ Eventually.of_forall fun _ ↦ Iff.rfl)
    (fun _ _ _ h ↦ h.elim)

omit [FanTests.System ι] in
private theorem marked_cont (D : Set ι) (b : Z) {d : (Set ι → Bool) → Bool} (hd : Continuous d) :
    Continuous (fun x ↦ if d x then p else inheritValue D b x) :=
  (continuous_of_discreteTopology (f := fun z : Bool × Bool ↦
    if z.1 then p else if z.2 then b else q)).comp (hd.prodMk (continuous_apply D))

private def other (v : Model) : Model → (Set ι → Bool) := by
  classical
  exact fun y ↦ match y with
    | child w z => if w = v then z.val else FanTests.origin
    | _ => FanTests.origin

private theorem separate_child {D : Set ι} (hd : D ∈ (FanTests.system ι)) (v : Model)
    (z : {x : (Set ι → Bool) // FanTests.Defect x}) (y : Model) (hy : rank y ≤ rank (child v z))
    (hne : child v z ≠ y) :
    ∃ f : Model → Z, ContinuousOn f (apex '' D)ᶜ ∧ f (child v z) ≠ f y := by
  classical
  have hnc : z.val ≠ FanTests.origin := fun h ↦ FanTests.origin_good (h ▸ z.property)
  have hno : z.val ≠ other v y := by
    cases y with
    | child w t =>
      by_cases h : w = v
      · subst w
        simpa [other] using (show z.val ≠ t.val from fun e ↦ hne (congrArg _ (Subtype.ext e)))
      simpa [other, h] using hnc
    | _ => exact hnc
  obtain ⟨d, hd', hz, hy', h0⟩ := FanTests.Tree.detect z.property hno
  let g : Rule := fun w b x ↦ if w = v ∧ d x then p else inheritValue D b x
  let f := read (fun _ ↦ q) g (fun _ _ _ ↦ False)
  have cont : ContinuousOn f (apex '' D)ᶜ := by
    apply unflagged
    · intro w b
      by_cases h : w = v
      · simpa [g, h] using marked_cont D b hd'
      simpa [g, h] using inherit_cont D b
    · intro w b
      simp [g, h0 FanTests.origin FanTests.origin_good, inherit_centre hd]
    · intro w b i hi
      simp [g, h0 _ (FanTests.evalAt_good i), inherit_mark i hi]
  have small (w : Model) (hw : rank w ≤ rank v) : f w = q := by
    induction w with
    | apex _ => rfl
    | child w t ih =>
      simp only [rank] at hw
      have hwv : w ≠ v := by rintro rfl; omega
      change g w (f w) t.val = q
      simp [g, hwv, inheritValue, ih (by omega)]
    | port w u k b ih =>
      simp only [rank] at hw
      have hwv : w ≠ v := by rintro rfl; omega
      have eq : f (port w u k b) = g w (f w) (u.atIndex k) := by simp [f, at_port]
      rw [eq]
      simp [g, hwv, inheritValue, ih (by omega)]
  have fy : f y = q := by
    cases y with
    | apex _ => rfl
    | child w t =>
      simp only [rank] at hy
      change g w (f w) t.val = q
      by_cases hw : w = v
      · subst w
        simp [other] at hy'
        simp [g, hy', inheritValue, small _ le_rfl]
      simp [g, hw, inheritValue, small w (by omega)]
    | port w u k b =>
      simp only [rank] at hy
      have hwv : w ≠ v := by rintro rfl; omega
      have eq : f (port w u k b) = g w (f w) (u.atIndex k) := by simp [f, at_port]
      rw [eq]
      simp [g, hwv, inheritValue, small w (by omega)]
  refine ⟨f, cont, ?_⟩
  rw [fy]
  change g v (f v) z.val ≠ q
  simp [g, hz, p_ne_q]

private theorem separate_apex {D : Set ι} (hd : D ∈ (FanTests.system ι)) (i j : ι) (hne : i ≠ j) :
    ∃ f : Model → Z, ContinuousOn f (apex '' D)ᶜ ∧ f (apex i) ≠ f (apex j) := by
  classical
  let a (k : ι) := if k = i then p else q
  let g : Rule := fun _ b x ↦ if x {i} then p else inheritValue D b x
  refine ⟨read a g (fun _ _ _ ↦ False), unflagged ?_ ?_ ?_, ?_⟩
  · exact fun _ b ↦ marked_cont D b (continuous_apply {i})
  · have hi : {i} ∉ (FanTests.system ι) := FanTests.System.free i
    intro w b
    simp [g, hi, inherit_centre hd]
  · intro w b k hk
    simp [g, a, inherit_mark k hk]
  change a i ≠ a j
  simp [a, hne.symm, p_ne_q]

/-- Every connected subset with at least two points contains a large set of apexes. -/
theorem large_apex {C : Set Model} (hc : IsPreconnected C)
    (hn : ¬C.Subsingleton) : {i | apex i ∈ C} ∈ (FanTests.system ι) := by
  by_contra h
  let D := {i | apex i ∈ C}ᶜ
  have hd : D ∈ (FanTests.system ι) := ((FanTests.system ι).mem_or_compl_mem _).resolve_left h
  have hs : C ⊆ (apex '' D)ᶜ := by
    rintro _ hx ⟨i, hi, rfl⟩
    exact hi hx
  apply hn
  intro x hx y hy
  wlog hle : rank y ≤ rank x generalizing x y
  · exact (this hy hx (le_of_not_ge hle)).symm
  by_contra hne
  have sep : ∃ f : Model → Z, ContinuousOn f (apex '' D)ᶜ ∧ f x ≠ f y := by
    cases x with
    | child v z => exact separate_child hd v z y hle hne
    | port v s j t => exact separate_port hd v s j t y hle hne
    | apex i =>
      cases y with
      | apex j => exact separate_apex hd i j fun h ↦ hne (congrArg apex h)
      | _ => simp [rank] at hle
  obtain ⟨f, hf, he⟩ := sep
  exact he ((hc.image f (hf.mono hs)).subsingleton (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

instance : BiconnectedSpace FanBridgeTree where
  partition_subsingleton S T hS hT hd _ := by
    by_contra! h
    obtain ⟨i, hi, hi'⟩ := ultra.nonempty_of_mem
      (ultra.inter_mem (large_apex hS h.1.not_subsingleton) (large_apex hT h.2.not_subsingleton))
    exact disjoint_left.mp hd hi hi'

end TopologyByExample.FanBridgeTree
