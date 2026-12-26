/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SignLimitsTerms
public import TopologyByExample.Theorems.SignLimitsInterval

/-!
# Adding sign separators in one step

For each limit-preserving real function add a label in the unit interval,
forced to one at positive values and zero at negative values. Use just
the initial sign vectors and their closure under interpolation and limits.
Encoding these vectors by a fixed set lets each step have the same size.
Taking the limit of the labels and returning its code preserves signs.
A binary function preserving limits cannot distinguish two points over the
same base point, by the path between their labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology Cardinal unitInterval

namespace TopologyByExample.SignLimits

variable {ι X J : Type}

/-- Combine a base limit operation with a rule giving the extra coordinate. -/
@[expose] public def advance (L : (ι → X) → X) (k : (ι → X × J) → J)
    (u : ι → X × J) : X × J :=
  (L (Prod.fst ∘ u), k u)

/-- A new coordinate respects eventual equality, does not split a fibre
by binary labels, and separates the signs of all earlier real functions. -/
public structure Extension (D : Ultrafilter ι) (L : (ι → X) → X)
    (k : (ι → X × J) → J) : Prop where
  /-- Only eventual values of the new coordinate and the base representatives
  given by limits of constant families matter. -/
  stable : ∀ u v, (∀ᶠ i in D, (u i).2 = (v i).2 ∧
    L (fun _ ↦ (u i).1) = L (fun _ ↦ (v i).1)) → k u = k v
  /-- A binary map preserving limits is constant on each fibre. -/
  fibres : ∀ g : X × J → Bool, Preserves D (advance L k) g → ∀ x a b, g (x, a) = g (x, b)
  /-- The signs of functions lifted from the base can now be separated. -/
  signs : ∀ f : X → ℝ, Preserves D L f → ∃ g : X × J → ℝ,
    Preserves D (advance L k) g ∧ (∀ x, 0 < f x.1 → g x = 1) ∧ (∀ x, f x.1 < 0 → g x = -1)

namespace Labels

variable (D : Ultrafilter ι) (L : (ι → X) → X)

private abbrev Test := {f : X → ℝ // Preserves D L f}

private def initial (x : X) (f : Test D L) : I := if 0 < f.val x then 1 else 0

private def eval : Term ι X → Test D L → I
  | .point x => initial D L x
  | .segment t a b => fun f ↦ Icc.convexComb (eval a f) (eval b f) t
  | .limit u => fun f ↦ intervalLimit D fun i ↦ eval (u i) f

private abbrev Label := ↥(range (eval D L))

variable {D L}

private def Fits (x : X) (v : Label D L) : Prop :=
  ∀ f, (0 < f.val x → v.val f = 1) ∧ (f.val x < 0 → v.val f = 0)

private def first (x : X) : Label D L := ⟨initial D L x, .point x, rfl⟩

private theorem fits_first (x : X) : Fits x (first (D := D) (L := L) x) := by
  intro f
  exact ⟨fun h ↦ ite_eq_left h, fun h ↦ ite_eq_right h.not_gt⟩

private def between (a b : Label D L) (t : I) : Label D L :=
  ⟨fun f ↦ Icc.convexComb (a.val f) (b.val f) t, by
    obtain ⟨s, hs⟩ := a.property
    obtain ⟨u, hu⟩ := b.property
    exact ⟨.segment t s u, by rw [eval, hs, hu]⟩⟩

private theorem fits_between {x : X} {a b : Label D L} (ha : Fits x a) (hb : Fits x b)
    (t : I) : Fits x (between a b t) := by
  intro f
  change (0 < f.val x → Icc.convexComb (a.val f) (b.val f) t = 1) ∧
    (f.val x < 0 → Icc.convexComb (a.val f) (b.val f) t = 0)
  exact ⟨fun h ↦ by rw [(ha f).1 h, (hb f).1 h, Icc.convexComb_eq],
    fun h ↦ by rw [(ha f).2 h, (hb f).2 h, Icc.convexComb_eq]⟩

private def collect (w : ι → Label D L) : Label D L :=
  ⟨fun f ↦ intervalLimit D (fun i ↦ (w i).val f), by
    choose u hu using fun i ↦ (w i).property
    exact ⟨.limit u, by simp only [eval, hu]⟩⟩

private theorem fits_collect {w : ι → Label D L} {u : ι → X} (hw : ∀ i, Fits (u i) (w i)) :
    Fits (L u) (collect w) := by
  intro f
  have h := f.property u
  constructor
  · intro hp
    apply intervalLimit_eq
    exact tendsto_const_nhds.congr' ((h.eventually (lt_mem_nhds hp)).mono fun i hi ↦
      ((hw i f).1 hi).symm)
  · intro hn
    apply intervalLimit_eq
    exact tendsto_const_nhds.congr' ((h.eventually (gt_mem_nhds hn)).mono fun i hi ↦
      ((hw i f).2 hi).symm)

variable (e : Label D L ↪ J)

private def decode (x : X) (j : J) : Label D L := by
  classical
  exact if h : ∃ v : Label D L, e v = j ∧ Fits x v then h.choose else first x

private def read (p : X × J) : Label D L :=
  decode e (L fun _ ↦ p.1) p.2

private theorem fits_const {x : X} {v : Label D L} :
    Fits (L fun _ ↦ x) v ↔ Fits x v := by
  have he (f : Test D L) : f.val (L fun _ ↦ x) = f.val x :=
    tendsto_nhds_unique (f.property fun _ ↦ x) tendsto_const_nhds
  simp only [Fits, he]

private theorem fits_read (p : X × J) : Fits p.1 (read e p) := by
  apply fits_const.mp
  unfold read decode
  split
  · next h => exact h.choose_spec.2
  · exact fits_first _

private theorem read_code {x : X} {v : Label D L} (hv : Fits x v) :
    read e (x, e v) = v := by
  unfold read decode
  split
  · next h => exact e.injective h.choose_spec.1
  · next h => exact (h ⟨v, rfl, fits_const.mpr hv⟩).elim

private def rule (u : ι → X × J) : J := e (collect (read e ∘ u))

private theorem stable (u v : ι → X × J) (h : ∀ᶠ i in D, (u i).2 = (v i).2 ∧
    L (fun _ ↦ (u i).1) = L (fun _ ↦ (v i).1)) :
    rule e u = rule e v := by
  apply congrArg e
  apply Subtype.ext
  funext f
  exact intervalLimit_congr D (h.mono fun _ hi ↦ by
    simp only [Function.comp_apply, read, hi.1, hi.2])

private theorem signs (f : X → ℝ) (hf : Preserves D L f) :
    ∃ g : X × J → ℝ, Preserves D (advance L (rule e)) g ∧
      (∀ p, 0 < f p.1 → g p = 1) ∧ (∀ p, f p.1 < 0 → g p = -1) := by
  let a : Test D L := ⟨f, hf⟩
  let stretch (x : I) : ℝ := 2 * x.val - 1
  have hs : Continuous stretch := (continuous_const.mul continuous_subtypeVal).sub continuous_const
  refine ⟨fun p ↦ stretch ((read e p).val a), fun u ↦ ?_, fun p hp ↦ ?_, fun p hp ↦ ?_⟩
    <;> dsimp only
  · have hr : read e (advance L (rule e) u) = collect (read e ∘ u) :=
      read_code e (fits_collect fun i ↦ fits_read e (u i))
    rw [hr]
    exact (hs.tendsto _).comp (tendsto_intervalLimit D fun i ↦ (read e (u i)).val a)
  · rw [(fits_read e p a).1 hp]
    norm_num [stretch]
  · rw [(fits_read e p a).2 hp]
    norm_num [stretch]

private theorem read_same {g : X × J → Bool} (hg : Preserves D (advance L (rule e)) g)
    {x : X} {a b : J} (h : read e (x, a) = read e (x, b)) :
    g (x, a) = g (x, b) := by
  have he : advance L (rule e) (fun _ ↦ (x, a)) = advance L (rule e) (fun _ ↦ (x, b)) := by
    refine Prod.ext ?_ ?_
    · rfl
    change e (collect (fun _ ↦ read e (x, a))) = _
    rw [h]
    rfl
  have ha := hg (fun _ ↦ (x, a))
  rw [he] at ha
  exact (tendsto_nhds_unique tendsto_const_nhds ha).trans
    (tendsto_nhds_unique (hg (fun _ ↦ (x, b))) tendsto_const_nhds)

private theorem along_path {g : X × J → Bool} (hg : Preserves D (advance L (rule e)) g)
    (x : X) (p : I → J) (hp : ∀ f, Continuous (fun t ↦ (read e (x, p t)).val f)) :
    Preserves D (intervalLimit D) (fun t ↦ g (x, p t)) := by
  intro u
  let q (t : I) := (x, p t)
  let c := q (intervalLimit D u)
  have he : advance L (rule e) (q ∘ u) = advance L (rule e) (fun _ ↦ c) := by
    refine Prod.ext ?_ ?_
    · rfl
    apply congrArg e
    apply Subtype.ext
    funext f
    exact (intervalLimit_eq D (((hp f).tendsto _).comp (tendsto_intervalLimit D u))).trans
      (intervalLimit_eq D (tendsto_const_nhds (x := (read e c).val f))).symm
  have h := hg (q ∘ u)
  have hc : g (advance L (rule e) fun _ ↦ c) = g c :=
    tendsto_nhds_unique (hg (fun _ ↦ c)) tendsto_const_nhds
  rw [he, hc] at h
  exact h

private theorem fibres {m : ι → ℕ} (hm : Tendsto m D atTop)
    (g : X × J → Bool) (hg : Preserves D (advance L (rule e)) g) (x : X) (a b : J) :
    g (x, a) = g (x, b) := by
  let v := read e (x, a)
  let w := read e (x, b)
  let p (t : I) := e (between v w t)
  have hr (t) : read e (x, p t) = between v w t :=
    read_code e (fits_between (fits_read e (x, a)) (fits_read e (x, b)) t)
  have hp : ∀ f, Continuous (fun t ↦ (read e (x, p t)).val f) := by
    intro f
    simp only [hr]
    exact Icc.continuous_convexComb _ _
  have he := constant_of_preserves_interval D hm (along_path e hg x p hp) 0 1
  refine (read_same e hg (x := x) (a := a) (b := p 0) ?_).trans
    (he.trans (read_same e hg (x := x) (a := p 1) (b := b) ?_))
  · rw [hr]
    exact Subtype.ext (funext fun _ ↦ (Icc.convexComb_zero _ _).symm)
  · rw [hr]
    exact Subtype.ext (funext fun _ ↦ Icc.convexComb_one _ _)

end Labels

open Labels in
/-- One coordinate of size two to aleph one suffices to separate all signs
over a base of at most that size. -/
public theorem exists_extension {D : Ultrafilter ι} {m : ι → ℕ} (hm : Tendsto m D atTop)
    (hι : #ι ≤ ℵ₁) (hX : #X ≤ 2 ^ ℵ₁) (hJ : #J = 2 ^ ℵ₁)
    (L : (ι → X) → X) : ∃ k : (ι → X × J) → J, Extension D L k := by
  have hc : #(Label D L) ≤ #J :=
    mk_range_le.trans ((term_size hι hX).trans_eq hJ.symm)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hc
  exact ⟨rule e, stable e, fibres e hm, signs e⟩

end TopologyByExample.SignLimits
