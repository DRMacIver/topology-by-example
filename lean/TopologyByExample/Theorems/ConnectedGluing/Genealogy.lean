/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedGluing.Seed

/-!
# Genealogy of the countable resolution

A root for each carrier label generates successive generations of new core
points. Every seed sheet is indexed by its parent and its fan apex. The
selected ports go to old core points, and the remaining ports create the
children born on precisely that sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ConnectedGluing

/-! ## Countable fans in a dense set of Baire space

Choose one marked point in each of a family of disjoint cylinders, converging
towards a single apex. The label map is constant on each cylinder and sends the
rest to the apex label. In particular every isolated fan label occurs also on
ports outside the chosen fan.
-/

section

/-- A copy of a fan with apex labelled by `y`. The complete fan is inside `D`
and the inverse label map extends to Baire space. -/
structure Fan (D : Set BaireSeq) {Y : Type} [TopologicalSpace Y] (y : Y) where
  /-- Chosen ports of the fan. -/
  w : Y → D
  /-- Labelling of the entire space. -/
  g : BaireSeq → Y
  /-- A chosen port has the prescribed label. -/
  left : ∀ z, g (w z).val = z
  /-- Labels vary continuously. -/
  continuous : Continuous g
  /-- The chosen ports vary continuously at the apex. -/
  apex : ContinuousAt (fun z ↦ (w z).val) y
  /-- The fan is closed. -/
  closed : IsClosed (range fun z ↦ (w z).val)
  /-- The whole fibre over a label other than the apex is open. -/
  isolated : ∀ z, z ≠ y → IsOpen (g ⁻¹' {z})
  /-- At the first digit departing from the apex, different labels in
  a given shell have distinct digits. -/
  split_shell : ∀ z v, z ≠ y → v ≠ y → z ≠ v → ∀ n,
    PiNat.firstDiff (w z).val (w y).val = n →
    PiNat.firstDiff (w v).val (w y).val = n → (w z).val n ≠ (w v).val n

namespace Fan

open Filter PiNat

variable {D : Set BaireSeq} {Y : Type} [TopologicalSpace Y] {y : Y}

/-- The chosen ports are distinct. -/
theorem injective (f : Fan D y) : Injective f.w := by
  intro z t h
  rw [← f.left z, ← f.left t, h]

private def key (a x : BaireSeq) : ℕ × ℕ := (firstDiff x a, x (firstDiff x a))

private lemma key_of_prefix {a x : BaireSeq} {n : ℕ}
    (hp : x ∈ cylinder a n) (hn : x n ≠ a n) : key a x = (n, x n) := by
  have he : firstDiff x a = n := by
    have hne : x ≠ a := fun h ↦ hn (congrFun h n)
    exact le_antisymm (le_of_not_gt fun h ↦ hn (apply_eq_of_lt_firstDiff h))
      ((mem_cylinder_iff_le_firstDiff hne n).mp hp)
  simp only [key, he]

private lemma key_local {a x : BaireSeq} (h : x ≠ a) :
    ∀ᶠ t in 𝓝 x, key a t = key a x := by
  let n := firstDiff x a
  filter_upwards [(isOpen_cylinder (fun _ ↦ ℕ) x (n + 1)).mem_nhds
    (self_mem_cylinder _ _)] with t ht
  have ht' := mem_cylinder_iff.mp ht
  have hn := ht' n (Nat.lt_succ_self _)
  have hp : t ∈ cylinder a n :=
    fun i hi ↦ (ht' i (Nat.lt_succ_of_lt hi)).trans (apply_eq_of_lt_firstDiff hi)
  rw [key_of_prefix hp (hn.trans_ne (apply_firstDiff_ne h)), hn]
  rfl

private lemma find_key (hD : Dense D) (a : BaireSeq) (n m : ℕ) (hm : m ≠ a n) :
    ∃ t : D, key a t.val = (n, m) := by
  obtain ⟨t, htd, ht⟩ := hD.exists_mem_open
    (isOpen_cylinder (fun _ ↦ ℕ) (update a n m) (n+1)) ⟨_, self_mem_cylinder _ _⟩
  have ht' := mem_cylinder_iff.mp ht
  have htm : t n = m := (ht' n (Nat.lt_succ_self _)).trans (update_self ..)
  have hp : t ∈ cylinder a n := fun i hi ↦
    (ht' i (Nat.lt_succ_of_lt hi)).trans (update_of_ne hi.ne ..)
  exact ⟨⟨t, htd⟩, (key_of_prefix hp (htm.trans_ne hm)).trans (by rw [htm])⟩

private lemma shell [T1Space Y] {U : ℕ → Set Y} (hb : HasAntitoneBasis (𝓝 y) U)
    (z : Y) : ∃ m : ℕ, z ≠ y → ∀ i, z ∈ U i ↔ i < m := by
  classical
  by_cases hz : z = y
  · exact ⟨0, fun h ↦ (h hz).elim⟩
  obtain ⟨i, hi⟩ := hb.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
    (show y ∈ ({z}ᶜ : Set Y) from Ne.symm hz))
  have hex : ∃ i, z ∉ U i := ⟨i, fun h ↦ hi h rfl⟩
  exact ⟨Nat.find hex, fun _ j ↦
    ⟨fun h ↦ lt_of_not_ge fun hj ↦ Nat.find_spec hex (hb.antitone hj h),
     fun h ↦ not_not.mp (Nat.find_min hex h)⟩⟩

/-- Construct the fan. The code of a non-apex label specifies the first digit
where its port should differ from the apex and the digit to use there. -/
theorem exists_fan [Countable Y] [FirstCountableTopology Y] [T1Space Y]
    (hD : Dense D) (y : Y) : Nonempty (Fan D y) := by
  classical
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens y).exists_antitone_subbasis
  choose r hr using shell hb
  obtain ⟨a, ha⟩ := hD.nonempty
  obtain ⟨e, he⟩ := exists_injective_nat Y
  let c : Y → ℕ × ℕ := fun z ↦ (r z, a (r z) + e z + 1)
  have hne (z) : (c z).2 ≠ a (r z) := by dsimp [c]; omega
  have hc : Injective c := by
    intro z t h
    obtain ⟨hr, hg⟩ := Prod.mk.inj h
    rw [hr] at hg
    exact he (Nat.add_left_cancel (Nat.add_right_cancel hg))
  choose t ht using fun z ↦ find_key hD a (r z) (c z).2 (hne z)
  let w : Y → D := fun z ↦ if z = y then ⟨a, ha⟩ else t z
  have hw : (w y).val = a := by simp [w]
  have hwk (z) (hz : z ≠ y) : key a (w z).val = c z := by
    rw [show w z = t z from ite_eq_right hz]
    exact ht z
  have wg : ContinuousAt (fun z ↦ (w z).val) y := by
    apply tendsto_pi_nhds.mpr
    intro i
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hb.mem i] with z hz
    by_cases h : z = y
    · rw [h]
    rw [hw]
    have hi : i < firstDiff (w z).val a := by
      rw [show firstDiff (w z).val a = r z from congrArg Prod.fst (hwk z h)]
      exact (hr z h i).mp hz
    exact (apply_eq_of_lt_firstDiff hi).symm
  let g := fun x ↦ extend c id (fun _ ↦ y) (key a x)
  have ga : g a = y := by
    apply extend_apply'
    rintro ⟨z, hz⟩
    apply hne z
    exact (congrArg Prod.snd hz).trans (congrArg a (congrArg Prod.fst hz).symm)
  have gw (z) : g (w z).val = z := by
    by_cases h : z = y
    · rw [h, hw, ga]
    simp only [g, hwk z h, hc.extend_apply, id]
  have hg (x) (hx : x ≠ a) : ∀ᶠ t in 𝓝 x, g t = g x := by
    filter_upwards [key_local hx] with t ht
    simp only [g, ht]
  have cg : Continuous g := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases h : x = a
    · subst x
      rw [ContinuousAt, ga, hb.tendsto_right_iff]
      intro i _
      filter_upwards [(isOpen_cylinder (fun _ ↦ ℕ) a (i+1)).mem_nhds
        (self_mem_cylinder _ _)] with x hx
      by_cases hz : g x = y
      · rw [hz]
        exact (hu i).1
      have hk : key a x = c (g x) := by
        by_cases h : ∃ z, c z = key a x
        · obtain ⟨z, hz⟩ := h
          simp only [g, ← hz, hc.extend_apply, id]
        · exact (hz (extend_apply' _ _ _ h)).elim
      have hxa : x ≠ a := fun h ↦ hz (h ▸ ga)
      apply (hr _ hz i).mpr
      rw [← show firstDiff x a = r (g x) from congrArg Prod.fst hk]
      exact (mem_cylinder_iff_le_firstDiff hxa _).mp hx
    exact tendsto_const_nhds.congr' ((hg x h).mono fun _ h ↦ h.symm)
  refine ⟨w, g, gw, cg, wg, ?_, ?_, ?_⟩
  · let j := fun z ↦ (w z).val
    have cj : Continuous (j ∘ g) := by
      refine continuous_iff_continuousAt.mpr fun x ↦ ?_
      by_cases h : x = a
      · refine ContinuousAt.comp ?_ cg.continuousAt
        rw [h, ga]
        exact wg
      exact tendsto_const_nhds.congr' ((hg x h).mono fun _ h ↦ congrArg j h.symm)
    have eq : range j = {x | j (g x) = x} := by
      ext x
      exact ⟨by rintro ⟨z, rfl⟩; exact congrArg j (gw z), fun hx ↦ ⟨g x, hx⟩⟩
    rw [eq]
    exact isClosed_eq cj continuous_id
  · intro z hz
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    change g x = z at hx
    have h : x ≠ a := fun h ↦ hz (hx.symm.trans (h ▸ ga))
    filter_upwards [hg x h] with t ht
    exact ht.trans hx
  · intro z v hz hv hne n hn hm h
    rw [hw] at hn hm
    apply hne
    apply hc
    rw [← hwk z hz, ← hwk v hv, key, key, hn, hm, h]

/-- A subset of labels is open in the embedded fan exactly when, if it
contains the apex label, it is a neighbourhood there in the carrier. -/
theorem open_iff (f : Fan D y) (A : Set Y) :
    (∃ U : Set BaireSeq, IsOpen U ∧ ∀ z, (f.w z).val ∈ U ↔ z ∈ A) ↔
      (y ∈ A → A ∈ 𝓝 y) := by
  refine ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨U, hu, he⟩ hy
    exact mem_of_superset (f.apex.preimage_mem_nhds (hu.mem_nhds ((he y).mpr hy)))
      fun z hz ↦ (he z).mp hz
  refine ⟨f.g ⁻¹' A, isOpen_iff_mem_nhds.mpr ?_, fun z ↦ by rw [mem_preimage, f.left]⟩
  intro x hx
  by_cases he : f.g x = y
  · exact f.continuous.continuousAt.preimage_mem_nhds (by rw [he]; exact h (he ▸ hx))
  exact mem_of_superset ((f.isolated _ he).mem_nhds (show x ∈ f.g ⁻¹' {f.g x} from rfl))
    (preimage_mono (singleton_subset_iff.mpr hx))

/-- The fan is complete for the Baire uniformity. -/
theorem complete (f : Fan D y) : IsComplete (range fun z ↦ (f.w z).val) :=
  f.closed.isComplete

/-- In the complete Baire ultrametric distinct labels lying in shell
`n` are distance `(1/2)^n` apart. -/
theorem shell_distance (f : Fan D y) {z v : Y} (hz : z ≠ y) (hv : v ≠ y) (h : z ≠ v)
    {n : ℕ} (hn : firstDiff (f.w z).val (f.w y).val = n)
    (hm : firstDiff (f.w v).val (f.w y).val = n) :
    PiNat.dist.dist (f.w z).val (f.w v).val = (1 / 2 : ℝ) ^ n := by
  have hp : (f.w z).val ∈ cylinder (f.w v).val n := by
    intro j hj
    exact (apply_eq_of_lt_firstDiff (hj.trans_eq hn.symm)).trans
      (apply_eq_of_lt_firstDiff (hj.trans_eq hm.symm)).symm
  have hd := f.split_shell _ _ hz hv h n hn hm
  have he := congrArg Prod.fst (key_of_prefix hp hd)
  change firstDiff (f.w z).val (f.w v).val = n at he
  rw [PiNat.dist_eq_of_ne (fun he ↦ hd (congrFun he n)), he]

/-- The unused ports still meet every nonempty open set. -/
theorem fresh [Countable Y] (f : Fan D y) (hD : Dense D) {V : Set BaireSeq}
    (hv : IsOpen V) (hn : V.Nonempty) : ∃ u : D, u ∉ range f.w ∧ u.val ∈ V := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨_, ⟨a, n, rfl⟩, _, hsub⟩ :=
    (isTopologicalBasis_cylinders (fun _ ↦ ℕ)).exists_subset_of_mem_open hx hv
  have : Nonempty Y := ⟨y⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Y
  let b := fun i ↦ if i < n then a i else (f.w (e (i-n))).val i + 1
  have hb : b ∈ V := hsub fun i hi ↦ ite_eq_left hi
  have hbr : b ∉ range (fun z ↦ (f.w z).val) := by
    rintro ⟨z, hz⟩
    obtain ⟨i, rfl⟩ := he z
    have h := congrFun hz (i+n)
    simp [b] at h
  obtain ⟨u, hu, huv, hur⟩ := hD.exists_mem_open (hv.inter f.closed.isOpen_compl)
    ⟨b, hb, hbr⟩
  refine ⟨⟨u, hu⟩, ?_, huv⟩
  rintro ⟨z, hz⟩
  exact hur ⟨z, congrArg Subtype.val hz⟩

/-- Unused ports with a prescribed label away from the apex. -/
theorem fresh_label [Countable Y] (f : Fan D y) (hD : Dense D) {z : Y} (hz : z ≠ y) :
    ∃ u : D, u ∉ range f.w ∧ f.g u.val = z :=
  f.fresh hD (f.isolated z hz) ⟨_, f.left z⟩

end Fan

end

/-- A choice of a fan at each label of a carrier. -/
structure Schedule (s : Seed) (Y : Type) [TopologicalSpace Y] where
  /-- The family of fan tests. -/
  fan : ∀ y : Y, Fan s.D y

namespace Schedule

variable {s : Seed} {Y : Type} [TopologicalSpace Y] (t : Schedule s Y)

/-- Given a dense supply of ports we may choose all fan tests. -/
theorem exists_schedule (s : Seed) (Y : Type) [TopologicalSpace Y] [Countable Y]
    [FirstCountableTopology Y] [T1Space Y] : Nonempty (Schedule s Y) :=
  ⟨⟨fun y ↦ (Fan.exists_fan s.dense y).some⟩⟩

/-- A new birth records the fan apex and a port outside that fan. -/
abbrev Step := {p : Y × s.D // p.2 ∉ range (t.fan p.1).w}

/-- A core point is specified by its list of births, most recent first,
and the label of its original root. -/
abbrev Core := List t.Step × Y

/-- Sheets are indexed by their parent and the apex of the indicated fan. -/
abbrev Index := t.Core × Y

/-- A root, corresponding to a label of the carrier. -/
def root (z : Y) : t.Core := ([], z)

/-- The label of a core point. -/
def label : t.Core → Y
  | ([], z) => z
  | (p :: _, _) => (t.fan p.val.1).g p.val.2.val

@[simp] lemma label_root (z : Y) : t.label (t.root z) = z := rfl

lemma injective_root : Injective t.root :=
  fun _ _ h ↦ congrArg Prod.snd h

/-- The vector obtained by substituting the given parent for the root of its label. -/
def ref (k : t.Core) (z : Y) : t.Core :=
  open Classical in if z = t.label k then k else t.root z

@[simp] lemma ref_label (k : t.Core) : t.ref k (t.label k) = k := by
  simp [ref]

@[simp] lemma label_ref (k : t.Core) (z : Y) : t.label (t.ref k z) = z := by
  unfold ref
  split
  · exact Eq.symm ‹_›
  · exact t.label_root z

@[simp] lemma ref_root (z w : Y) : t.ref (t.root z) w = t.root w := by
  by_cases h : w = z
  · rw [h]
    exact t.ref_label (t.root z)
  · simp [ref, h]

lemma ref_length (k : t.Core) (z : Y) : (t.ref k z).1.length ≤ k.1.length := by
  unfold ref
  split
  · exact le_rfl
  · exact Nat.zero_le _

/-- The child born at an unused port. -/
def child (i : t.Index) (u : s.D) (hu : u ∉ range (t.fan i.2).w) : t.Core :=
  (⟨(i.2, u), hu⟩ :: i.1.1, i.1.2)

lemma label_child (i : t.Index) (u : s.D) (hu : u ∉ range (t.fan i.2).w) :
    t.label (t.child i u hu) = (t.fan i.2).g u.val := rfl

lemma child_length (i : t.Index) (u : s.D) (hu : u ∉ range (t.fan i.2).w) :
    (t.child i u hu).1.length = i.1.1.length + 1 := rfl

lemma child_ne_ref (i : t.Index) (u : s.D) (hu : u ∉ range (t.fan i.2).w) (z : Y) :
    t.child i u hu ≠ t.ref i.1 z := by
  intro h
  have := t.ref_length i.1 z
  rw [← h, child_length] at this
  exact Nat.not_succ_le_self _ this

lemma child_injective {i j : t.Index} {u v : s.D} {hu hv}
    (h : t.child i u hu = t.child j v hv) : i = j ∧ u = v := by
  obtain ⟨hl, hx⟩ := Prod.mk.inj h
  obtain ⟨he, ht⟩ := List.cons.inj hl
  obtain ⟨hy, hu⟩ := Prod.mk.inj (congrArg Subtype.val he)
  exact ⟨Prod.ext (Prod.ext ht hx) hy, hu⟩

lemma root_or_child (k : t.Core) :
    k = t.root k.2 ∨ ∃ i u hu, k = t.child i u hu := by
  rcases k with ⟨_ | ⟨⟨⟨y, u⟩, hu⟩, l⟩, z⟩
  · exact .inl rfl
  · exact .inr ⟨((l, z), y), u, hu, rfl⟩

/-- The attachment of an arbitrary port of a sheet. -/
def attach (i : t.Index) (u : s.D) : t.Core :=
  open Classical in
  if h : u ∈ range (t.fan i.2).w then t.ref i.1 ((t.fan i.2).g u.val)
  else t.child i u h

lemma attach_fan (i : t.Index) (z : Y) :
    t.attach i ((t.fan i.2).w z) = t.ref i.1 z := by
  simp [attach, Fan.left]

lemma attach_fresh (i : t.Index) (u : s.D) (hu : u ∉ range (t.fan i.2).w) :
    t.attach i u = t.child i u hu := by
  simp [attach, hu]

lemma label_attach (i : t.Index) (u : s.D) :
    t.label (t.attach i u) = (t.fan i.2).g u.val := by
  by_cases h : u ∈ range (t.fan i.2).w
  · obtain ⟨z, rfl⟩ := h
    rw [attach_fan, label_ref, Fan.left]
  · rw [t.attach_fresh i u h, label_child]

lemma injective_attach (i : t.Index) : Injective (t.attach i) := by
  intro u v h
  by_cases hu : u ∈ range (t.fan i.2).w
  · obtain ⟨z, rfl⟩ := hu
    rw [attach_fan] at h
    by_cases hv : v ∈ range (t.fan i.2).w
    · obtain ⟨w, rfl⟩ := hv
      rw [attach_fan] at h
      have he := congrArg t.label h
      rw [label_ref, label_ref] at he
      rw [he]
    rw [t.attach_fresh i v hv] at h
    exact (t.child_ne_ref i v hv z h.symm).elim
  rw [t.attach_fresh i u hu] at h
  by_cases hv : v ∈ range (t.fan i.2).w
  · obtain ⟨w, rfl⟩ := hv
    rw [attach_fan] at h
    exact (t.child_ne_ref i u hu w h).elim
  rw [t.attach_fresh i v hv] at h
  exact (t.child_injective h).2

/-- Labels on an unpadded sheet. -/
def pieceLabel (i : t.Index) := (t.fan i.2).g ∘ s.project

lemma continuous_pieceLabel (i : t.Index) : Continuous (t.pieceLabel i) :=
  (t.fan i.2).continuous.comp s.continuous

lemma pieceLabel_port (i : t.Index) (u : s.D) :
    t.pieceLabel i (s.port u) = t.label (t.attach i u) := by
  rw [pieceLabel, comp_apply, s.project_port, label_attach]

end Schedule

end TopologyByExample.ConnectedGluing
