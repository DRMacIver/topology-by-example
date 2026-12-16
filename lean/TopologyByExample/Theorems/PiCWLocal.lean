/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWAspherical
import all TopologyByExample.Theorems.CWAspherical
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Contractible open neighbourhoods in CW complexes

A partial family of paths is continuous on its open domain. We extend the family over
successive skeleta by pushing a collar of each attaching sphere radially outward.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Metric Filter ContinuousMap
open scoped unitInterval

namespace TopologyByExample.CWComplexes.Local

open WeakContraction RelCWComplex

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private inductive Slot (X : Type*)
  | empty
  | full (x : X)

open Slot

private instance : TopologicalSpace (Slot X) where
  IsOpen s := (empty ∈ s → s = univ) ∧ IsOpen (full ⁻¹' s)
  isOpen_univ := ⟨fun _ ↦ rfl, isOpen_univ⟩
  isOpen_inter s t hs ht :=
    ⟨fun h ↦ by rw [hs.1 h.1, ht.1 h.2, inter_univ], hs.2.inter ht.2⟩
  isOpen_sUnion s hs := by
    constructor
    · intro h
      obtain ⟨t, ht, he⟩ := mem_sUnion.mp h
      exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨t, ht, by rw [(hs _ ht).1 he]; trivial⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun t ht ↦ (hs _ ht).2

private def live (F : Y → Slot X) := {y | ∃ p, F y = full p}

private def get (c : X) : Slot X → X
  | empty => c
  | full p => p

private theorem opened {F : Y → Slot X} (h : Continuous F) : IsOpen (live F) := by
  have ho : IsOpen (range (full : X → Slot X)) := by
    refine ⟨fun he ↦ ?_, ?_⟩
    · obtain ⟨_, he⟩ := he
      contradiction
    · rw [preimage_range]
      exact isOpen_univ
  have e : live F = F ⁻¹' range full := by ext; simp [live, eq_comm]
  exact e.symm ▸ ho.preimage h

private theorem get_cont (c : X) : ContinuousOn (get c) (range full) := by
  rw [continuousOn_iff_continuous_domRestrict, continuous_def]
  intro U hu
  refine isOpen_induced_iff.mpr ⟨full '' U, ⟨?_, ?_⟩, ?_⟩
  · rintro ⟨_, _, h⟩
    contradiction
  · rwa [preimage_image_eq _ (show Function.Injective (full : X → Slot X) from
      fun _ _ h ↦ Slot.full.inj h)]
  ext ⟨_, x, rfl⟩
  simp [get]

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem get_eq {F : Y → Slot X} (c : X) {x : Y} (hx : x ∈ live F) :
    full (get c (F x)) = F x := by
  obtain ⟨p, hp⟩ := hx
  rw [hp]
  rfl

private theorem pack {D : Set Y} (hd : IsOpen D) (P : Y → I → X)
    (hp : ContinuousOn (Function.uncurry P) (D ×ˢ univ)) :
    ∃ F : C(Y, Slot C(I, X)), live F = D ∧
      ∀ y ∈ D, ∀ c : C(I, X), ∀ t, get c (F y) t = P y t := by
  classical
  let Q : C(D × I, X) := ⟨fun p ↦ P p.1.val p.2,
    hp.comp_continuous ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
      fun p ↦ ⟨p.1.property, trivial⟩⟩
  let F (y : Y) := if h : y ∈ D then full (Q.curry ⟨y, h⟩) else empty
  have hc : Continuous F := by
    rw [continuous_def]
    intro U hu
    by_cases h : empty ∈ U
    · rw [hu.1 h, preimage_univ]
      exact isOpen_univ
    have he : F ⁻¹' U = Subtype.val '' (Q.curry ⁻¹' (full ⁻¹' U)) := by
      ext y
      constructor
      · intro hy
        change F y ∈ U at hy
        unfold F at hy
        split at hy
        · next hy' => exact ⟨⟨y, hy'⟩, hy, rfl⟩
        exact (h hy).elim
      rintro ⟨z, hz, rfl⟩
      change F z.val ∈ U
      rw [show F z.val = full (Q.curry z) from dite_eq_left z.property]
      exact hz
    rw [he]
    exact hd.isOpenMap_subtypeVal _ (hu.2.preimage Q.curry.continuous)
  refine ⟨⟨F, hc⟩, ?_, fun y hy c t ↦ ?_⟩
  · ext y
    change (∃ p, F y = full p) ↔ y ∈ D
    by_cases hy : y ∈ D <;> simp [F, hy]
  change get c (F y) t = _
  unfold F
  rw [dite_eq_left hy]
  rfl

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem live_iff {F : Y → Slot X} {y : Y} :
    y ∈ live F ↔ F y ≠ empty := by
  change (∃ p, F y = full p) ↔ _
  cases F y <;> simp

omit [TopologicalSpace X] in
private theorem slot_eq {p q : Slot X} (c : X) (he : p ≠ empty ↔ q ≠ empty)
    (h : p ≠ empty → get c p = get c q) : p = q := by
  cases p <;> cases q <;> simp_all [get]

private def path (c : X) (p : Slot C(I, X)) := get (ContinuousMap.const I c) p

private theorem trace_cont {F : Y → Slot C(I, X)} {S : Set Y} (c : X)
    (h : ContinuousOn F S) (hs : S ⊆ live F) :
    ContinuousOn (fun y ↦ path c (F y)) S :=
  (get_cont _).comp h fun _ hy ↦ ⟨_, get_eq (ContinuousMap.const I c) (hs hy)⟩

private noncomputable def ramp (a b t : I) : I :=
  projIcc 0 1 zero_le_one ((t.val - a.val) / (b.val - a.val))

private theorem ramp_cont (a b : I) : Continuous (ramp a b) :=
  continuous_projIcc.comp ((continuous_subtypeVal.sub continuous_const).div_const _)

private theorem ramp_lo {a b t : I} (hab : a < b) (ht : t ≤ a) : ramp a b t = 0 := by
  have h : (t.val - a.val) / (b.val - a.val) ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr ht) (sub_nonneg.mpr hab.le)
  ext
  simp [ramp, projIcc, h]

private theorem ramp_hi {a b t : I} (hab : a < b) (ht : b ≤ t) : ramp a b t = 1 := by
  have h : 1 ≤ (t.val - a.val) / (b.val - a.val) :=
    (one_le_div (sub_pos.mpr (show a.val < b.val from hab))).mpr
      (sub_le_sub_right (show b.val ≤ t.val from ht) a.val)
  ext
  simp [ramp, projIcc, min_eq_left h]

section Build

variable [T2Space X] [CWComplex (univ : Set X)] {c : X} {U : Set X} {n : ℕ}

private structure Family (c : X) (U : Set X) (n : ℕ) where
  F : X → Slot C(I, X)
  a : I
  pos : 0 < a
  cont : ContinuousOn F (sk X n)
  inside : ∀ y ∈ sk X n, y ∈ live F → y ∈ U
  start : ∀ y ∈ sk X n, y ∈ live F → ∀ t ≤ a, path c (F y) t = y
  stop : ∀ y ∈ sk X n, y ∈ live F → path c (F y) 1 = c
  stays : ∀ y ∈ sk X n, y ∈ live F → ∀ t, path c (F y) t ∈ sk X n ∩ live F

private structure Piece (s : Family c U n) (b : I) (j : Cell X n) where
  H : C(Disk n, Slot C(I, X))
  edge : ∀ v ∈ rim n, H v = s.F (charMap j v)
  inside : ∀ v ∈ live H, charMap j v ∈ U
  start : ∀ v ∈ live H, ∀ t ≤ b, path c (H v) t = charMap j v
  stop : ∀ v ∈ live H, path c (H v) 1 = c
  stays : ∀ v ∈ live H, ∀ t, path c (H v) t ∈ sk X n ∩ live s.F ∨
    ∃ w ∈ live H, charMap j w = path c (H v) t
private lemma extend_cells (s : Family c U n) {b : I} (A : ∀ j : Cell X n, Piece s b j) :
    ∃ F : X → Slot C(I, X), EqOn F s.F (sk X n) ∧ ∀ j v, F (charMap j v) = (A j).H v := by
  classical
  let rep := fun y : X ↦ ∃ j : Cell X n, ∃ v : Disk n, v.val ∈ ball 0 1 ∧ charMap j v = y
  let F : X → Slot C(I, X) := fun y ↦
    if h : rep y then (A h.choose).H h.choose_spec.choose else s.F y
  have hsk : EqOn F s.F (sk X n) := by
    intro y hy
    have hn : ¬ rep y := by
      rintro ⟨j, v, hv, rfl⟩
      exact Set.disjoint_left.mp (disjoint_skeletonLT_openCell (j := j) le_rfl) hy
        ⟨v.val, hv, rfl⟩
    exact dite_eq_right hn
  refine ⟨F, hsk, ?_⟩
  intro j v
  by_cases hv : v.val ∈ ball 0 1
  · have he : rep (charMap j v) := ⟨j, v, hv, rfl⟩
    unfold F
    rw [dite_eq_left he]
    suffices ∀ i : Cell X n, ∀ w : Disk n, w.val ∈ ball 0 1 → charMap i w = charMap j v →
        (A i).H w = (A j).H v from
      this _ _ he.choose_spec.choose_spec.1 he.choose_spec.choose_spec.2
    intro i w hw heq
    have hji : i = j := by
      have h := eq_of_not_disjoint_openCell (j := i) (i := j)
        (Set.not_disjoint_iff.mpr ⟨charMap j v, ⟨w.val, hw, heq⟩, ⟨v.val, hv, rfl⟩⟩)
      simpa using h
    subst i
    have hwv : w = v := Subtype.ext ((RelCWComplex.map n j).injOn
      (by rw [source_eq]; exact hw) (by rw [source_eq]; exact hv) heq)
    rw [hwv]
  · have hvs : v ∈ rim n := by
      change v.val ∈ sphere (0 : Fin n → ℝ) 1
      apply mem_sphere.mpr
      exact le_antisymm (mem_closedBall.mp v.property) (not_lt.mp (mt mem_ball.mpr hv))
    exact (hsk (charMap_rim j hvs)).trans ((A j).edge v hvs).symm

private theorem advance (s : Family c U n) {b : I} (hb : 0 < b) (hle : b ≤ s.a)
    (A : ∀ j : Cell X n, Piece s b j) :
    ∃ s' : Family c U (n + 1), EqOn s'.F s.F (sk X n) ∧
      ∀ j v, s'.F (charMap j v) = (A j).H v := by
  obtain ⟨F, hF, hFA⟩ := extend_cells s A
  have old {x : X} (hx : x ∈ sk X n) : x ∈ live F ↔ x ∈ live s.F := by
    rw [live_iff, live_iff, hF hx]
  have new (j : Cell X n) (v : Disk n) : charMap j v ∈ live F ↔ v ∈ live (A j).H := by
    rw [live_iff, live_iff, hFA]
  have incl : sk X n ∩ live s.F ⊆ sk X (n + 1) ∩ live F :=
    fun _ h ↦ ⟨sk_mono (Nat.le_succ _) h.1, (old h.1).mpr h.2⟩
  refine ⟨⟨F, b, hb, continuousOn_sk _ _ ?_, ?_, ?_, ?_, ?_⟩, hF, hFA⟩
  · intro m hm j
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hm) with hmn | rfl
    · exact (s.cont.congr hF).comp_continuous (charMap j).continuous fun v ↦
        sk_mono hmn (charMap_mem j v)
    exact (show F ∘ charMap j = (A j).H from funext (hFA j)).symm ▸ (A j).H.continuous
  · intro y hy hl
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · exact s.inside _ hy ((old hy).mp hl)
    exact (A j).inside _ ((new j v).mp hl)
  · intro y hy hl t ht
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · rw [hF hy]
      exact s.start _ hy ((old hy).mp hl) t (ht.trans hle)
    rw [hFA]
    exact (A j).start _ ((new j v).mp hl) _ ht
  · intro y hy hl
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · rw [hF hy]
      exact s.stop _ hy ((old hy).mp hl)
    rw [hFA]
    exact (A j).stop _ ((new j v).mp hl)
  · intro y hy hl t
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · rw [hF hy]
      exact incl (s.stays _ hy ((old hy).mp hl) t)
    rw [hFA]
    rcases (A j).stays _ ((new j v).mp hl) t with h | ⟨w, hw, he⟩
    · exact incl h
    rw [← he]
    exact ⟨charMap_mem j w, (new j w).mpr hw⟩

end Build

private theorem run_compact {U : Set X} (hu : IsOpen U) (p : Y × I → X)
    (hc : ContinuousOn p (univ ×ˢ univ)) : IsOpen {y | ∀ t, p (y, t) ∈ U} := by
  rw [univ_prod_univ, continuousOn_univ] at hc
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨A, B, ha, _, hay, hb, h⟩ := generalized_tube_lemma isCompact_singleton
    isCompact_univ (hu.preimage hc) (show {y} ×ˢ univ ⊆ p ⁻¹' U from by
      rintro ⟨_, t⟩ ⟨rfl, _⟩; exact hy t)
  exact mem_of_superset (ha.mem_nhds (hay rfl)) fun z hz t ↦ h ⟨hz, hb (mem_univ t)⟩

section Collar

variable {k : ℕ}

private abbrev Punct (k : ℕ) := {v : Disk (k + 1) // v.val ≠ 0}

private noncomputable def push (v : Punct k) (t : I) : Disk (k + 1) :=
  ⟨radialPush (t, v.val.val), radialPush_mem t v.val.property v.property⟩

private theorem cont_push : Continuous (Function.uncurry (push (k := k))) := by
  have hn : ∀ p : Punct k × I, ‖p.1.val.val‖ ≠ 0 :=
    fun p ↦ norm_ne_zero_iff.mpr p.1.property
  unfold Function.uncurry push radialPush
  fun_prop (disch := exact hn _)

private theorem push_one (v : Punct k) : push v 1 ∈ rim (k + 1) :=
  radialPush_one_sphere v.property

private theorem push_zero (v : Punct k) : push v 0 = v.val :=
  Subtype.ext (radialPush_zero _)

private theorem push_add (v : Punct k) (s t : I) :
    let w : Punct k := ⟨push v s, radialPush_ne s v.property⟩
    ∃ r : I, push w t = push v r ∧ (t = 1 → r = 1) := by
  let r : I := ⟨s.val + t.val * (1 - s.val), by
    constructor <;> nlinarith [s.property.1, s.property.2, t.property.1, t.property.2]⟩
  refine ⟨r, Subtype.ext ?_, fun ht ↦ by subst t; ext; simp [r]⟩
  change radialPush (t, radialPush (s, v.val.val)) = radialPush (r, v.val.val)
  have ha := norm_ne_zero_iff.mpr v.property
  have hb := norm_ne_zero_iff.mpr (radialPush_ne s v.property)
  rw [radialPush_norm s v.property] at hb
  unfold radialPush
  dsimp only [r]
  rw [show ‖((1 - s.val) + s.val / ‖v.val.val‖) • v.val.val‖ =
    (1 - s.val) * ‖v.val.val‖ + s.val from radialPush_norm s v.property, smul_smul]
  congr 1
  field_simp
  ring

private def collar (f : C(Disk (k + 1), X)) (F : X → Slot C(I, X)) (U : Set X) :=
  {v : Punct k | f (push v 1) ∈ live F ∧ ∀ t, f (push v t) ∈ U}

private theorem collar_stays {f : C(Disk (k + 1), X)} {F : X → Slot C(I, X)}
    {U : Set X} {v : Punct k} (hv : v ∈ collar f F U) (t : I) :
    (⟨push v t, radialPush_ne t v.property⟩ : Punct k) ∈ collar f F U := by
  constructor
  · obtain ⟨r, hr, h1⟩ := push_add v t 1
    rw [hr, h1 rfl]
    exact hv.1
  · intro u
    obtain ⟨r, hr, _⟩ := push_add v t u
    rw [hr]
    exact hv.2 r

private theorem extend_open {D : Set Y} (hd : IsOpen D) (f : C(D, Slot X)) :
    ∃ g : C(Y, Slot X), (∀ y : D, g y = f y) ∧ ∀ y ∈ live g, y ∈ D := by
  classical
  let g (y : Y) := if h : y ∈ D then f ⟨y, h⟩ else empty
  have he (y : D) : g y = f y := dite_eq_left y.property
  have hmiss (y : Y) (hy : y ∉ D) : g y = empty := dite_eq_right hy
  have hc : Continuous g := by
    rw [continuous_def]
    intro T ht
    by_cases h : empty ∈ T
    · rw [ht.1 h, preimage_univ]; exact isOpen_univ
    have eq : g ⁻¹' T = Subtype.val '' (f ⁻¹' T) := by
      ext y
      constructor
      · intro hy
        by_cases hd' : y ∈ D
        · exact ⟨⟨y, hd'⟩, show f ⟨y, hd'⟩ ∈ T by rw [← he]; exact hy, rfl⟩
        exact (h (hmiss y hd' ▸ (show g y ∈ T from hy))).elim
      rintro ⟨y, hy, rfl⟩
      exact show g y ∈ T by rw [he]; exact hy
    rw [eq]
    exact hd.isOpenMap_subtypeVal _ (ht.preimage f.continuous)
  exact ⟨⟨g, hc⟩, he, fun y hy ↦ of_not_not fun h ↦ live_iff.mp hy (hmiss y h)⟩

variable [T2Space X] [CWComplex (univ : Set X)] {c : X} {U : Set X}

private theorem attach (s : Family c U (k + 1)) (hu : IsOpen U) {b : I} (hb : b < s.a)
    (j : Cell X (k + 1)) : Nonempty (Piece s b j) := by
  let f := charMap j
  let g (v : Punct k) := f (push v 1)
  have hg : Continuous g :=
    f.continuous.comp (cont_push.comp (continuous_id.prodMk continuous_const))
  have hm (v : Punct k) : g v ∈ sk X (k + 1) := charMap_rim j (push_one v)
  have hfg := s.cont.comp_continuous hg hm
  let D := collar f s.F U
  have hd : IsOpen D := (opened hfg).inter
    (run_compact hu _ (f.continuous.comp cont_push).continuousOn)
  let L (v : Punct k) (t : I) := f (push v (ramp b s.a t))
  let R (v : Punct k) := path c (s.F (g v))
  let P (v : Punct k) (t : I) := if t ≤ s.a then L v t else R v t
  have hl : Continuous (Function.uncurry L) :=
    f.continuous.comp (cont_push.comp
      (continuous_fst.prodMk ((ramp_cont _ _).comp continuous_snd)))
  have hr : ContinuousOn R D :=
    trace_cont c hfg.continuousOn (fun v hv ↦ hv.1)
  have hp : ContinuousOn (Function.uncurry P) (D ×ˢ univ) := by
    apply ContinuousOn.if (p := fun p : Punct k × I ↦ p.2 ≤ s.a)
    · rintro ⟨v, t⟩ ⟨⟨hv, _⟩, hfront⟩
      have ht : t = s.a :=
        frontier_le_subset_eq continuous_snd continuous_const hfront
      subst t
      change f (push v (ramp b s.a s.a)) = R v s.a
      rw [ramp_hi hb le_rfl]
      exact (s.start _ (hm v) hv.1 _ le_rfl).symm
    · exact hl.continuousOn
    exact ((hr.comp continuousOn_fst (s := D ×ˢ univ) fun _ h ↦ h.1).eval
      continuousOn_snd).mono inter_subset_left
  obtain ⟨H, hD, hH⟩ := pack hd P hp
  have ho : IsOpen {v : Disk (k + 1) | v.val ≠ 0} :=
    isOpen_ne_fun continuous_subtypeVal continuous_const
  obtain ⟨G, he, hsub⟩ := extend_open ho H
  have iff' (v : Punct k) : v.val ∈ live G ↔ v ∈ D := by
    rw [← hD, live_iff, live_iff, he]
  have eq (v : Punct k) (hv : v ∈ D) (t : I) : path c (G v.val) t = P v t := by
    rw [he]
    exact hH v hv _ t
  have old (v : Punct k) (hv : v.val ∈ rim (k + 1)) (t : I) : push v t = v.val :=
    Subtype.ext (radialPush_sphere_fix _ hv)
  refine ⟨⟨G, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro v hv
    have hn : v.val ≠ 0 := norm_ne_zero_iff.mp
      ((mem_sphere_zero_iff_norm.mp hv).trans_ne one_ne_zero)
    let w : Punct k := ⟨v, hn⟩
    have hw : v ∈ live G ↔ f v ∈ live s.F := by
      rw [iff' w]
      change (g w ∈ live s.F ∧ ∀ t, f (push w t) ∈ U) ↔ _
      simp only [g, old w hv]
      exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun _ ↦ s.inside _ (charMap_rim j hv) h⟩⟩
    refine slot_eq (ContinuousMap.const I c) (by rw [← live_iff, ← live_iff]; exact hw) ?_
    intro h
    have hm' := hw.mp (live_iff.mpr h)
    apply ContinuousMap.ext
    intro t
    change path c (G w.val) t = path c (s.F (f w.val)) t
    rw [eq w ((iff' w).mp (live_iff.mpr h))]
    unfold P L R g
    simp only [old w hv]
    split
    · next ht => exact (s.start _ (charMap_rim j hv) hm' _ ht).symm
    rfl
  · intro v hv
    let w : Punct k := ⟨v, hsub v hv⟩
    have hh := ((iff' w).mp hv).2 0
    rwa [push_zero] at hh
  · intro v hv t ht
    let w : Punct k := ⟨v, hsub v hv⟩
    change path c (G w.val) t = _
    rw [eq w ((iff' w).mp hv), show P w t = L w t from ite_eq_left (ht.trans hb.le)]
    unfold L
    rw [ramp_lo hb ht, push_zero]
  · intro v hv
    let w : Punct k := ⟨v, hsub v hv⟩
    have hw := (iff' w).mp hv
    change path c (G w.val) 1 = c
    rw [eq w hw]
    unfold P
    split
    · next ht =>
      unfold L
      rw [ramp_hi hb (show s.a ≤ 1 from s.a.property.2)]
      exact (s.start _ (hm w) hw.1 1 ht).symm.trans (s.stop _ (hm w) hw.1)
    exact s.stop _ (hm w) hw.1
  · intro v hv t
    let w : Punct k := ⟨v, hsub v hv⟩
    have hw := (iff' w).mp hv
    have hh : path c (G v) t = P w t := eq w hw t
    rw [hh]
    unfold P
    split
    · exact Or.inr ⟨_, (iff' _).mpr (collar_stays hw (ramp b s.a t)), rfl⟩
    exact Or.inl (s.stays _ (hm w) hw.1 t)

end Collar

section Initial

variable [T2Space X] [cw : CWComplex (univ : Set X)] {c : X} {U : Set X} {n : ℕ}

private def blank (c : X) (U : Set X) (n : ℕ) : Family c U n where
  F := fun _ ↦ empty
  a := 1
  pos := zero_lt_one
  cont := continuousOn_const
  inside := fun _ _ h ↦ (live_iff.mp h rfl).elim
  start := fun _ _ h ↦ (live_iff.mp h rfl).elim
  stop := fun _ _ h ↦ (live_iff.mp h rfl).elim
  stays := fun _ _ h ↦ (live_iff.mp h rfl).elim

private def skip (c : X) (U : Set X) (b : I) (j : Cell X n) : Piece (blank c U n) b j where
  H := ContinuousMap.const _ empty
  edge := fun _ _ ↦ rfl
  inside := fun _ h ↦ (live_iff.mp h rfl).elim
  start := fun _ h ↦ (live_iff.mp h rfl).elim
  stop := fun _ h ↦ (live_iff.mp h rfl).elim
  stays := fun _ h ↦ (live_iff.mp h rfl).elim

private theorem first (hu : IsOpen U) (hc : c ∈ U) (j : Cell X n) {v₀ : Disk n}
    (hv : v₀.val ∈ ball 0 1) (he : charMap j v₀ = c) {b : I} (hb : b < 1) :
    ∃ p : Piece (blank c U n) b j, v₀ ∈ live p.H := by
  let f := cw.map n j
  have hf : ContinuousOn f (ball 0 1) :=
    (cw.continuousOn n j).mono ball_subset_closedBall
  have hnh : f ⁻¹' U ∩ ball 0 1 ∈ 𝓝 v₀.val :=
    inter_mem ((hf.continuousAt (isOpen_ball.mem_nhds hv)).preimage_mem_nhds
      (hu.mem_nhds (show charMap j v₀ ∈ U by rwa [he]))) (isOpen_ball.mem_nhds hv)
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hnh
  let D := {v : Disk n | v.val ∈ ball v₀.val ε}
  have hd : IsOpen D := isOpen_ball.preimage continuous_subtypeVal
  have hd₀ : v₀ ∈ D := mem_ball_self hε
  let z (v : Disk n) (t : I) :=
    (1 - (ramp b 1 t).val) • v.val + (ramp b 1 t).val • v₀.val
  have hz (v : Disk n) (h : v ∈ D) (t : I) : z v t ∈ ball v₀.val ε :=
    convex_ball _ _ h hd₀ (sub_nonneg.mpr (ramp b 1 t).property.2)
      (ramp b 1 t).property.1 (sub_add_cancel _ _)
  have hzc : Continuous (Function.uncurry z) := by
    have ht := ramp_cont b 1
    unfold Function.uncurry z
    fun_prop
  obtain ⟨H, hD, hH⟩ := pack hd (fun v t ↦ f (z v t))
    (hf.comp hzc.continuousOn (s := D ×ˢ univ) fun p h ↦ (hsub (hz p.1 h.1 p.2)).2)
  have eq (v : Disk n) (h : v ∈ live H) (t : I) : path c (H v) t = f (z v t) :=
    hH v (hD ▸ h) _ t
  refine ⟨⟨H, ?_, fun v h ↦ (hsub (show v ∈ D by rwa [← hD])).1, ?_, ?_, ?_⟩,
    hD.symm ▸ hd₀⟩
  · intro v h
    change H v = empty
    by_contra he'
    have hv' : v ∈ D := hD ▸ live_iff.mpr he'
    exact (mem_ball.mp (hsub hv').2).ne (mem_sphere.mp h)
  · intro v h t ht
    rw [eq v h]
    simp [z, ramp_lo hb ht]
    rfl
  · intro v h
    rw [eq v h]
    change f v₀.val = c at he
    simpa [z, ramp_hi hb le_rfl] using he
  · intro v h t
    have hzt := hz v (hD ▸ h) t
    rw [eq v h]
    exact Or.inr ⟨⟨_, ball_subset_closedBall (hsub hzt).2⟩, hD.symm ▸ hzt, rfl⟩

private theorem initial (hu : IsOpen U) (hc : c ∈ U) :
    ∃ n, ∃ s : Family c U (n + 1), c ∈ sk X (n + 1) ∩ live s.F := by
  classical
  have hx : c ∈ ⋃ n, ⋃ j : Cell X n, openCell n j := by
    rw [CWComplex.iUnion_openCell_eq_complex]; trivial
  obtain ⟨n, j, v, hv, he⟩ := mem_iUnion₂.mp hx
  obtain ⟨b, hb, hb'⟩ := exists_between (zero_lt_one : (0 : I) < 1)
  let v₀ : Disk n := ⟨v, ball_subset_closedBall hv⟩
  obtain ⟨p, hp⟩ := first hu hc j (v₀ := v₀) hv he hb'
  let A : ∀ i : Cell X n, Piece (blank c U n) b i :=
    Function.update (skip c U b) j p
  obtain ⟨s, _, h⟩ := advance (blank c U n) hb hb'.le A
  have he' : charMap j v₀ = c := he
  refine ⟨n, s, he' ▸ charMap_mem j v₀, ?_⟩
  rw [live_iff, ← congrArg s.F he', h, show A j = p from Function.update_self ..]
  exact live_iff.mp hp

end Initial

section Limit

variable [T2Space X] [CWComplex (univ : Set X)] {c : X} {U : Set X}

private theorem step (hu : IsOpen U) (n : ℕ) (s : Family c U (n + 1)) :
    ∃ s' : Family c U (n + 2), EqOn s'.F s.F (sk X (n + 1)) := by
  obtain ⟨b, hb, hba⟩ := exists_between s.pos
  obtain ⟨s', h, _⟩ := advance s hb hba.le fun j ↦ (attach s hu hba j).some
  exact ⟨s', h⟩

private theorem neighbourhood (hu : IsOpen U) (hc : c ∈ U) :
    ∃ V ∈ 𝓝 c, IsOpen V ∧ V ⊆ U ∧ ContractibleSpace V := by
  classical
  obtain ⟨k, s, hcs⟩ := initial hu hc
  choose next hn using step (c := c) hu
  let S : (n : ℕ) → Family c U (k + n + 1) :=
    Nat.rec s fun n a ↦ next (k + n) a
  have compat {n m : ℕ} (h : n ≤ m) :
      EqOn (S m).F (S n).F (sk X (k + n + 1)) := by
    induction m, h using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ m h ih =>
      intro y hy
      exact (hn (k + m) (S m) (sk_mono (show k + n + 1 ≤ k + m + 1 by omega) hy)).trans
        (ih hy)
  have hex (x : X) : ∃ n, x ∈ sk X (k + n + 1) := by
    have ht : x ∈ ⋃ n, sk X n := by
      unfold sk
      rw [iUnion_skeletonLT_eq_complex]
      exact mem_univ _
    obtain ⟨n, hx⟩ := mem_iUnion.mp ht
    exact ⟨n, sk_mono (by omega : n ≤ k + n + 1) hx⟩
  choose d hd using hex
  let F (x : X) := (S (d x)).F x
  have he (n : ℕ) : EqOn F (S n).F (sk X (k + n + 1)) := by
    intro x hx
    rcases le_total n (d x) with h | h
    · exact compat h hx
    exact (compat h (hd x)).symm
  have hF : Continuous F := by
    rw [continuous_iff_isClosed]
    intro T ht
    rw [CWComplex.closed univ _ (subset_univ _)]
    intro n j
    exact closed_inter F j (((S n).cont.congr (he n)).comp_continuous
      (charMap j).continuous (fun v ↦ sk_mono (by omega : n + 1 ≤ k + n + 1)
        (charMap_mem j v))) ht
  let V := live F
  have hv : IsOpen V := opened hF
  have hcv : c ∈ V := by
    rw [show V = live F from rfl, live_iff, he 0 hcs.1]
    exact live_iff.mp hcs.2
  have inside (x : V) : x.val ∈ U := (S (d x)).inside _ (hd x) x.property
  have stay (x : V) (t : I) : path c (F x) t ∈ V := by
    have h := (S (d x)).stays _ (hd x) x.property t
    exact live_iff.mpr fun heq ↦ live_iff.mp h.2 ((he (d x) h.1).symm.trans heq)
  refine ⟨V, hv.mem_nhds hcv, hv, fun x hx ↦ inside ⟨x, hx⟩,
    (contractible_iff_id_nullhomotopic V).mpr ⟨⟨c, hcv⟩, ⟨?_⟩⟩⟩
  have hpath : Continuous (fun x : V ↦ path c (F x)) :=
    (trace_cont c hF.continuousOn (S := V) subset_rfl).domRestrict
  exact {
    toFun := fun p ↦ ⟨_, stay p.2 p.1⟩
    continuous_toFun := ((hpath.comp continuous_snd).eval continuous_fst).subtype_mk _
    map_zero_left := fun x ↦ Subtype.ext ((S (d x)).start _ (hd x) x.property 0
      (S (d x)).pos.le)
    map_one_left := fun x ↦ Subtype.ext ((S (d x)).stop _ (hd x) x.property) }

end Limit

/-- Every CW complex has a neighbourhood basis of contractible open sets. -/
theorem localContractible [h : CWComplexSpace X] : LocalHomotopy.LocalContractible X := by
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  intro x U hu
  obtain ⟨V, hv, ho, hs, hc⟩ := neighbourhood isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hu)
  exact ⟨V, hv, ho, hs.trans interior_subset, hc⟩

end TopologyByExample.CWComplexes.Local
