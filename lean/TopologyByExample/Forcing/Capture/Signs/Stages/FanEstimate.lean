/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.FanPositions
public import TopologyByExample.Forcing.Capture.Signs.Stages.FanTables
public import TopologyByExample.Forcing.Capture.Signs.Stages.StationLimit

/-!
# Signs along a fan

Suppose the station at every stem of a fan handles the signs for the tests of an elementary
submodel. Then the sign of a name in the submodel is eventually the sign of its label at each
stem. An upper bound on the value of a series of the submodel at these signs also
holds for the limit series at the signs of the labels. The proof is an induction over
the stems at which finitely many of the variables are not yet determined.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan.Labelling.Inside

open TransitiveModel Elementary CaptureFrame CaptureTraces CaptureIteration CaptureEvents
open Capture.Trace CaptureSmall CaptureSmall.Germ CaptureSmall.Walsh Filter ForcingPoset Topology
open Program Language

variable {M : CTM.{u}} {F : System M.carrier}
  {S X T A E D f s t x y z θ N δ T' L Z : ZFSet.{u}}
  {p : Labelling F S X (tests M.carrier X S) T} (h : p.Inside θ N T' L)

omit h in
/-- Two variables with the same sign have the same value. -/
theorem assignment_congr (h : x ∈ Z ↔ y ∈ Z) : assignment Z x = assignment Z y :=
  Bool.eq_iff_iff.mpr (by simpa [assignment] using h)

omit h in
/-- The label at a stem of an array listing the labels at the children. -/
theorem child_label {a : F.poset.ElementName T} (ha : a.Realizes E)
    (hs : s ∈ finSeqs ZFSet.omega) (hf : Germ.Array S (tests M.carrier X S) f) (hx : x ∈ S)
    (hl : ∀ i, p.Computes E (snoc s (zfNat i)) (seq f x i)) (hy : p.Computes E s y) :
    (p.node s hs).Label f x y := by
  obtain ⟨z, ⟨hz, hlz⟩, -⟩ := (p.node s hs).unique hf hx
  have := p.of_children ha.code.mem hs hf hx hz hlz ((p.children_iff hs _).mp (.of_forall hl))
  exact p.unique ha hy this ▸ hlz

include h

variable (hW : ∀ s hs, (p.node s hs).Within θ N δ T' Z) (hZ : Z ∈ M.carrier)

include hW hZ

/-- The sign of a name of the submodel is the sign of its label. -/
theorem signs (hA : A ∈ N) (hAc : ArrayCode F.poset X S T A) (ht : t ∈ S) (j : ℕ)
    {a : F.poset.ElementName T} (ha : a.Realizes (entryAt F.poset.P S A (joinArg t j)))
    (hy : p.Computes (entryAt F.poset.P S A (joinArg t j)) s y) :
    F.AtStem s fun x ↦ a.eval x ∈ Z ↔ y ∈ Z := by
  have hx := arg_mem (h.base.algebra h.sections) ht j
  refine p.induct ha.code.mem (fun s y ↦ F.AtStem s fun x ↦ a.eval x ∈ Z ↔ y ∈ Z) ?_ ?_ s y hy
  · intro s hs y hy hv
    have := (System.atStem_event (R := fun x ↦ a.eval x = y) ha.code (trans p.alphabet hy)
      fun x ↦ (ha.iff x y).symm).mpr hv
    obtain ⟨q, hq, hqs, hh⟩ := this
    exact ⟨q, hq, hqs, fun x hx ↦ iff_of_eq (congrArg (· ∈ Z) (hh x hx))⟩
  intro s hs y hy hc f' _ x' _ _ hh
  obtain ⟨f, hf, hfa, hT, hl⟩ := h.children hA hAc hs
  have w := hW s hs
  have hS := h.base.domain.empty
  obtain ⟨W, v, -, hv, hg, -, hval⟩ := w.exists_basis hf hfa (h.naturals.trans h.grow)
    fun x hx i ↦ (hT x hx i).1
  have hsig := (p.node s hs).holds hg hfa hx hy
    (child_label ha hs hfa hx (hl t ht j) hc)
    (fun i ↦ by
      obtain ⟨l, hl⟩ := hval ∅ hS t ht j i
      exact hl ▸ hv.pool (h.base.domain.pair hS ht) l) (w.available f hf hfa)
  have hev : ∀ᶠ i in (p.node s hs).filter,
      F.AtStem (snoc s (zfNat i)) fun x ↦ a.eval x ∈ Z ↔ y ∈ Z := by
    filter_upwards [hh, hsig] with i ⟨h₁, h₂⟩ h₃
    rw [p.unique ha h₁ (hl t ht j i)] at h₂
    obtain ⟨q, hq, hqs, h'⟩ := h₂
    exact ⟨q, hq, hqs, fun x hx ↦ (h' x hx).trans h₃⟩
  have hev := (p.children_iff hs fun k ↦
    F.AtStem (snoc s k) fun x ↦ a.eval x ∈ Z ↔ y ∈ Z).mp hev
  have hb (x : F.poset.Generics) :
      x.property.point (a.name.belongs (F.poset.checkName hZ)) ↔ a.eval x ∈ Z :=
    (Name.point_belongs _ _ x.property).trans (by rw [Name.eval_checkName]; rfl)
  by_cases hyZ : y ∈ Z
  · exact (System.atStem_children hs fun x ↦ (hb x).trans (iff_true_right hyZ).symm).mpr hev
  exact (System.atStem_children (a := (a.name.belongs (F.poset.checkName hZ))ᶜ) hs fun x ↦
    (x.property.point_compl _).trans ((not_congr (hb x)).trans (iff_false_right hyZ).symm)).mpr hev

section Bound

variable {c : F.poset.Generics → Series ℕ} {r n d : ℕ} {C : ℝ}

omit h hW hZ in
/-- The coefficients read from a named table converge at each stem. -/
theorem coefficient_tendsto (hs : s ∈ finSeqs ZFSet.omega) (he : CaptureEvents.Code F.poset S E)
    (hSM : S ∈ M.carrier) {e : Finset ℕ → Fraction → ZFSet.{u}} (hm : ∀ m q, e m q ∈ S)
    (hc : ∀ x m q, Happens E x.val (e m q) ↔ fraction q < c x m)
    (hw : F.AtStem s fun x ↦ Weight (c x) d C) (m : Finset ℕ) :
    Tendsto (fun x ↦ c x m) (F.basis hs).filter
      (𝓝 (amount fun q ↦ F.AtStem s fun x ↦ Happens E x.val (e m q))) := by
  have := ratioLimit_spec (D := (F.basis hs).filter) (f := fun x ↦ c x m) (C := C)
    (((System.atStem_iff hs).mp hw).mono fun x hx ↦ hx.abs_le m) fun q ↦ by
      have hv (x : F.poset.Generics) := he.point_value (trans hSM (hm m q)) x.property
      simp only [← hc, ← hv]
      exact F.decides hs (he.value (trans hSM (hm m q)))
  convert this using 2
  unfold ratioLimit
  congr 1
  funext q
  rw [System.atStem_iff hs]
  simp only [hc]

variable (hA : A ∈ N) (hAc : ArrayCode F.poset X S T A) (ht : t ∈ S)
  (hinj : ∀ x : F.poset.Generics, Function.Injective (seq (eval S A x.val) t))
  (hE : E ∈ N) (hEn : Named F.poset S (tests M.carrier X S) E)
  (hc : ∀ x m q, Happens E x.val (ZFSet.pair t (entry (r, n, m) q)) ↔ fraction q < c x m)
  (hL : ∀ ε > 0, ∃ K : ℕ, ∀ x, Weight (c x) d C → ∀ m, ε ≤ |c x m| → m ⊆ Finset.range K)

include hA hAc ht hinj hE hEn hc hL

/-- An upper bound on the values near a stem holds for the limit series at the signs of the
labels, up to an error for which the needed variables are bounded by a name. -/
theorem bound_add {a : F.poset.ElementName T} (ha : a.Realizes D) {ε b : ℝ}
    (hK : ∀ x, Weight (c x) d C → ∃ K, a.eval x = zfNat K ∧ Trims (c x) (below K (c x)) ε)
    (hs : s ∈ finSeqs ZFSet.omega) {l : ℕ → ZFSet.{u}}
    (hl : ∀ j, p.Computes (entryAt F.poset.P S A (joinArg t j)) s (l j)) {G : Series ℕ}
    (hG : ∀ m, Tendsto (fun x ↦ c x m) (F.basis hs).filter (𝓝 (G m)))
    (hw : F.AtStem s fun x ↦ Weight (c x) d C ∧
      value (c x) (assignment Z ∘ seq (eval S A x.val) t) ≤ b) :
    value G (assignment Z ∘ l) ≤ b + 2 * ε := by
  obtain ⟨v, -, -, -, hv⟩ := h.exists_parameters hAc
  obtain ⟨y, -, hy⟩ := p.total ha hs
  have al := h.base.algebra h.sections
  refine p.induct ha.code.mem (fun s y ↦ ∀ (hs : s ∈ finSeqs ZFSet.omega) (l : ℕ → ZFSet.{u})
    (G : Series ℕ), (∀ j, p.Computes (entryAt F.poset.P S A (joinArg t j)) s (l j)) →
      (∀ m, Tendsto (fun x ↦ c x m) (F.basis hs).filter (𝓝 (G m))) →
      (F.AtStem s fun x ↦ Weight (c x) d C ∧
        value (c x) (assignment Z ∘ seq (eval S A x.val) t) ≤ b) →
      value G (assignment Z ∘ l) ≤ b + 2 * ε) ?_ ?_ s y hy hs l G hl hG hw
  · intro s _ y hy hv' hs l G hl hG hw
    have hw := (System.atStem_iff hs).mp hw
    have hd := (System.atStem_iff hs).mp ((System.atStem_event (R := fun x ↦ a.eval x = y)
      ha.code (trans p.alphabet hy) fun x ↦ (ha.iff x y).symm).mpr hv')
    obtain ⟨x, hx, hx'⟩ := (hw.and hd).exists
    obtain ⟨K, hKx, -⟩ := hK x hx.1
    refine limit_value (D := (F.basis hs).filter) (F := c) (G := G) (d := d) (C := C) (ε := ε)
      (K := K) (z := fun x ↦ assignment Z ∘ seq (eval S A x.val) t) (y := assignment Z ∘ l)
      (b := b) (hw.mono fun _ h ↦ h.1) hG ?_ (fun j ↦ ?_) (hw.mono fun _ h ↦ h.2)
    · filter_upwards [hw, hd] with x' h₁ h₂
      obtain ⟨K', hK', hh⟩ := hK x' h₁.1
      obtain rfl : K' = K := zfNat_injective (hK'.symm.trans (h₂.trans (hx'.symm.trans hKx)))
      exact hh
    filter_upwards [(System.atStem_iff hs).mp (h.signs hW hZ hA hAc ht j (hv t ht j).1 (hl j))]
      with x' hh
    rw [(hv t ht j).2] at hh
    exact assignment_congr hh
  intro s _ y _ hyc f' _ x' _ _ hh hs l G hl hG hw
  obtain ⟨f, hf, hfa, hT, hlf⟩ := h.children hA hAc hs
  obtain ⟨g, hg, hgB, hlg⟩ := h.limits hE hEn hs r n
  have w := hW s hs
  have hs' (i : ℕ) : snoc s (zfNat i) ∈ finSeqs ZFSet.omega :=
    snoc_mem_finSeqs hs (zfNat_mem_omega i)
  have hem (m : Finset ℕ) (q : Fraction) : ZFSet.pair t (entry (r, n, m) q) ∈ S :=
    al.pair ht ((language (h.base.frame h.sections)).arg ((r, n, m), q))
  have hser (i : ℕ) : series g (joinArg t i) = fun m ↦ amount fun q ↦
      F.AtStem (snoc s (zfNat i)) fun x ↦ Happens E x.val (ZFSet.pair t (entry (r, n, m) q)) := by
    funext m
    unfold series
    congr 1
    exact funext fun q ↦ propext (hlg t ht i m q)
  have hch : ∀ᶠ i in (p.node s hs).filter, F.AtStem (snoc s (zfNat i)) fun x ↦
      Weight (c x) d C ∧ value (c x) (assignment Z ∘ seq (eval S A x.val) t) ≤ b :=
    (p.children_iff hs fun k ↦ F.AtStem (snoc s k) fun x ↦
      Weight (c x) d C ∧ value (c x) (assignment Z ∘ seq (eval S A x.val) t) ≤ b).mpr hw.children
  have hlim {i : ℕ} (hi : F.AtStem (snoc s (zfNat i)) fun x ↦
      Weight (c x) d C ∧ value (c x) (assignment Z ∘ seq (eval S A x.val) t) ≤ b) (m) :
      Tendsto (fun x ↦ c x m) (F.basis (hs' i)).filter (𝓝 (series g (joinArg t i) m)) := by
    rw [hser]
    refine coefficient_tendsto (d := d) (C := C) (hs' i) hEn.toCode h.base.mem_S hem hc ?_ m
    obtain ⟨q, hq, hqs, h'⟩ := hi
    exact ⟨q, hq, hqs, fun x hx ↦ (h' x hx).1⟩
  have hwt {i : ℕ} (hi : F.AtStem (snoc s (zfNat i)) fun x ↦
      Weight (c x) d C ∧ value (c x) (assignment Z ∘ seq (eval S A x.val) t) ≤ b) :
      Weight (series g (joinArg t i)) d C :=
    limit_weight (((System.atStem_iff (hs' i)).mp hi).mono fun _ h ↦ h.1) (hlim hi)
  have ht' := w.tendsto_series hf hfa hg hgB (h.naturals.trans h.grow) (fun x hx i ↦ (hT x hx i).1)
    (fun x hx i ↦ by rw [p.tag]; exact (hT x hx i).2) ht ?_ (l := l) (fun j ↦ ⟨?_, ?_⟩)
    (hch.mono fun i hi ↦ hwt hi).frequently (G := G) ?_ ?_
  · refine le_of_tendsto ht' ?_
    filter_upwards [hh, hch] with i ⟨_, hi⟩ hi'
    exact hi (hs' i) _ _ (fun j ↦ hlf t ht j i) (hlim hi') hi'
  · refine .of_forall fun i j k he ↦ ?_
    have := (System.atStem_iff (hs' i)).mp
      ((p.eq_iff (hv t ht j).1 (hv t ht k).1 (hlf t ht j i) (hlf t ht k i)).mp he)
    obtain ⟨x, hx⟩ := this.exists
    rw [(hv t ht j).2, (hv t ht k).2] at hx
    exact hinj x hx
  · exact (p.parts (hv t ht j).1.code.mem (hl j)).2
  · exact child_label (hv t ht j).1 hs hfa (arg_mem al ht j) (hlf t ht j) (hl j)
  · refine fun m ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    have := ((System.atStem_iff hs).mpr
      (Metric.tendsto_nhds.mp (hG m) (ε / 2) (by positivity))).children
    filter_upwards [(p.children_iff hs fun k ↦
      F.AtStem (snoc s k) fun x ↦ dist (c x m) (G m) < ε / 2).mpr this, hch] with i h₁ h₂
    refine lt_of_le_of_lt (le_of_tendsto ((hlim h₂ m).dist tendsto_const_nhds)
      (((System.atStem_iff (hs' i)).mp h₁).mono fun x hx ↦ hx.le)) (by linarith)
  intro ε hε
  obtain ⟨K, hK'⟩ := hL (ε / 2) (by positivity)
  refine ⟨(Finset.range K).powerset, hch.mono fun i hi m hm ↦ ?_⟩
  refine lt_of_le_of_lt (le_of_tendsto (hlim hi m).abs
    (((System.atStem_iff (hs' i)).mp hi).mono fun x hx ↦ ?_)) (show ε / 2 < ε by linarith)
  exact (not_le.mp fun hle ↦ hm (Finset.mem_powerset.mpr (hK' x hx.1 m hle))).le

end Bound

end TopologyByExample.Forcing.CaptureFan.Labelling.Inside
