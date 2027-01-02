/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Power sets and function spaces

Monotonicity and currying use uniquely specified graphs and hold in ZF.
The successor bound and the final simultaneous enumeration of a family
of sets use Choice.

This file was written by Gemini (Google's AI model), Claude (Anthropic's AI model)
and Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}}

section
variable [TransitiveZF M]

/-- Singleton embedding `a ↪ 𝒫^M(a)` in ZF. -/
theorem hasInjectionIn_self_powersetIn {a : ZFSet.{u}} (ha : a ∈ M) :
    HasInjectionIn M a (powersetIn M a) :=
  hasInjectionIn_of_unique (P := fun x y ↦ y = {x}) ha (powersetIn_mem ha) (by zfdef)
    (fun x hx ↦ ⟨_, (mem_powersetIn ha).mpr ⟨singleton_mem (trans ha hx),
      fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hx⟩, rfl⟩)
    (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
    fun x _ y _ _ _ h h' ↦ ZFSet.singleton_injective (h.symm.trans h')

/-- **Cantor's theorem** in the model: the power set of `a` does not inject into `a`. -/
theorem not_hasInjectionIn_powersetIn {a : ZFSet.{u}} (ha : a ∈ M) :
    ¬ HasInjectionIn M (powersetIn M a) a := fun h ↦
  not_hasSurjectionIn_powersetIn ha (hasSurjectionIn_of_hasInjectionIn (powersetIn_mem ha) ha
    ((mem_powersetIn ha).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩) h)

end

/-- For every `a ∈ M`, `cardSuccIn M a` injects into `𝒫^M(a)` inside `M`. -/
theorem hasInjectionIn_cardSuccIn_powersetIn [TransitiveModel M] {a : ZFSet.{u}} (ha : a ∈ M) :
    HasInjectionIn M (cardSuccIn M a) (powersetIn M a) :=
  hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem ha) ha
    (not_hasInjectionIn_powersetIn ha)

section
variable [TransitiveZF M]

/-- An injection `a ↪ b` in `M` induces an injection `𝒫^M(a) ↪ 𝒫^M(b)` in `M` (via direct image). -/
theorem hasInjectionIn_powersetIn_of_hasInjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hinj : HasInjectionIn M a b) : HasInjectionIn M (powersetIn M a) (powersetIn M b) := by
  obtain ⟨f, hf, hfn, hi⟩ := hinj
  refine hasInjectionIn_of_unique (P := fun x y ↦ y = ZFSet.sep (fun v ↦ ∃ u ∈ x,
    ZFSet.pair u v ∈ f) b) (powersetIn_mem ha) (powersetIn_mem hb) (by zfdef) (fun x hx ↦ ?_)
    (fun _ _ _ _ _ _ h k ↦ h.trans k.symm) ?_
  · have hx := ((mem_powersetIn ha).mp hx).1
    exact ⟨_, (mem_powersetIn hb).mpr ⟨sep_mem_of_definable (by zfdef) hb, ZFSet.sep_subset⟩, rfl⟩
  · have key {x x' u : ZFSet.{u}} (hx : x ⊆ a) (hx' : x' ⊆ a) (hu : u ∈ x)
        (h : ZFSet.sep (fun v ↦ ∃ u ∈ x, ZFSet.pair u v ∈ f) b =
          ZFSet.sep (fun v ↦ ∃ u ∈ x', ZFSet.pair u v ∈ f) b) : u ∈ x' := by
      obtain ⟨v, huv, -⟩ := hfn.2 u (hx hu)
      have hv := (ZFSet.pair_mem_prod.mp (hfn.1 huv)).2
      have hm : v ∈ ZFSet.sep (fun v ↦ ∃ u ∈ x, ZFSet.pair u v ∈ f) b :=
        ZFSet.mem_sep.mpr ⟨hv, u, hu, huv⟩
      obtain ⟨-, w, hw, hwv⟩ := ZFSet.mem_sep.mp (h ▸ hm)
      exact hi u (hx hu) w (hx' hw) v hv huv hwv ▸ hw
    intro x hx x' hx' _ _ e e'
    have hx := ((mem_powersetIn ha).mp hx).2
    have hx' := ((mem_powersetIn ha).mp hx').2
    have h := e.symm.trans e'
    exact ZFSet.ext fun u ↦ ⟨fun hu ↦ key hx hx' hu h, fun hu ↦ key hx' hx hu h.symm⟩

/-- Postcomposition with an injection `b ↪ c` gives `funsIn M a b ↪ funsIn M a c` in `M`. -/
theorem hasInjectionIn_funsIn_of_codomain {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hc : c ∈ M) (hinj : HasInjectionIn M b c) :
    HasInjectionIn M (funsIn M a b) (funsIn M a c) := by
  obtain ⟨f, hf, hi⟩ := hinj
  refine hasInjectionIn_of_unique (P := fun g h ↦ ∀ x ∈ a, apply h x = apply f (apply g x))
    (funsIn_mem ha hb) (funsIn_mem ha hc) (by zfdef) (fun g hg ↦ ?_) ?_
    fun g hg g' hg' _ _ e e' ↦ ?_
  · obtain ⟨hg, hgn⟩ := (mem_funsIn ha hb).mp hg
    obtain ⟨h, hh, hhn, he⟩ := exists_graph_of_definable
      (P := fun x y ↦ y = apply f (apply g x)) ha hc (by zfdef)
      (fun x hx ↦ ⟨_, apply_mem_codomain hi.1 (apply_mem_codomain hgn hx), rfl⟩)
      (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
    exact ⟨h, (mem_funsIn ha hc).mpr ⟨hh, hhn⟩, he⟩
  · intro f _ g hg k hk h h'
    exact isFunc_ext ((mem_funsIn ha hc).mp hg).2 ((mem_funsIn ha hc).mp hk).2 fun x hx ↦
      (h x hx).trans (h' x hx).symm
  · obtain ⟨-, hg⟩ := (mem_funsIn ha hb).mp hg
    obtain ⟨-, hg'⟩ := (mem_funsIn ha hb).mp hg'
    exact isFunc_ext hg hg' fun x hx ↦ hi.apply_inj (apply_mem_codomain hg hx)
      (apply_mem_codomain hg' hx) ((e x hx).symm.trans (e' x hx))

/-- Currying injection `funsIn M a (𝒫^M(b)) ↪ 𝒫^M(a × b)` inside `M`. -/
theorem hasInjectionIn_funsIn_powersetIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    HasInjectionIn M (funsIn M a (powersetIn M b)) (powersetIn M (ZFSet.prod a b)) := by
  have hP := powersetIn_mem hb
  have hab := prod_mem ha hb
  refine hasInjectionIn_of_unique (P := fun F Z ↦ ∀ x ∈ a, ∀ y ∈ b,
    ZFSet.pair x y ∈ Z ↔ y ∈ apply F x) (funsIn_mem ha hP) (powersetIn_mem hab) (by zfdef)
    (fun F hF ↦ ?_) ?_ fun F hF F' hF' _ _ e e' ↦ ?_
  · obtain ⟨hF, hFn⟩ := (mem_funsIn ha hP).mp hF
    refine ⟨ZFSet.pairSep (fun x y ↦ y ∈ apply F x) a b, (mem_powersetIn hab).mpr
      ⟨pairSep_mem (by zfdef) ha hb, fun z hz ↦ by
        obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩, fun x hx y hy ↦ ?_⟩
    simp [hx, hy]
  · intro f _ Z hz W hw h k
    have hs := ((mem_powersetIn hab).mp hz).2
    have ht := ((mem_powersetIn hab).mp hw).2
    ext z
    constructor
    · intro hy
      obtain ⟨x, hx, y, hy', rfl⟩ := ZFSet.mem_prod.mp (hs hy)
      exact (k x hx y hy').mpr ((h x hx y hy').mp hy)
    · intro hy
      obtain ⟨x, hx, y, hy', rfl⟩ := ZFSet.mem_prod.mp (ht hy)
      exact (h x hx y hy').mpr ((k x hx y hy').mp hy)
  · obtain ⟨-, hF⟩ := (mem_funsIn ha hP).mp hF
    obtain ⟨-, hF'⟩ := (mem_funsIn ha hP).mp hF'
    refine isFunc_ext hF hF' fun x hx ↦ ZFSet.ext fun y ↦ ?_
    have h := ((mem_powersetIn hb).mp (apply_mem_codomain hF hx)).2
    have h' := ((mem_powersetIn hb).mp (apply_mem_codomain hF' hx)).2
    exact ⟨fun hy ↦ (e' x hx y (h hy)).mp ((e x hx y (h hy)).mpr hy),
      fun hy ↦ (e x hx y (h' hy)).mp ((e' x hx y (h' hy)).mpr hy)⟩

/-- The functions from `a` to `b` are subsets of `a × b`. -/
theorem hasInjectionIn_funsIn_powersetIn_prod {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    HasInjectionIn M (funsIn M a b) (powersetIn M (ZFSet.prod a b)) :=
  hasInjectionIn_of_subset (funsIn_mem ha hb) fun _ hf ↦
    (mem_powersetIn (prod_mem ha hb)).mpr (((mem_funsIn ha hb).mp hf).imp_right (·.1))

/-- If `a` injects into `b`, then the functions from `a` inject into the functions from `b`. -/
theorem hasInjectionIn_funsIn_of_domain_inj {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hc : c ∈ M) (h0 : ∅ ∈ c) (hinj : HasInjectionIn M a b) :
    HasInjectionIn M (funsIn M a c) (funsIn M b c) := by
  obtain ⟨e, he, hef⟩ := hinj
  let R (f y z : ZFSet.{u}) :=
    (∀ x ∈ a, apply e x = y → z = apply f x) ∧ ((∀ x ∈ a, apply e x ≠ y) → z = ∅)
  have hu (f y z w : ZFSet.{u}) (h : R f y z) (k : R f y w) : z = w := by
    by_cases hs : ∃ x ∈ a, apply e x = y
    · obtain ⟨x, hx, he⟩ := hs
      exact (h.1 x hx he).trans (k.1 x hx he).symm
    have hn : ∀ x ∈ a, apply e x ≠ y := fun x hx h ↦ hs ⟨x, hx, h⟩
    exact (h.2 hn).trans (k.2 hn).symm
  refine hasInjectionIn_of_unique (P := fun f g ↦ ∀ y ∈ b, R f y (apply g y))
    (funsIn_mem ha hc) (funsIn_mem hb hc) (by unfold R; zfdef) (fun f hf ↦ ?_) ?_ ?_
  · obtain ⟨hfM, hff⟩ := (mem_funsIn ha hc).mp hf
    have ht : ∀ y ∈ b, ∃ z ∈ c, R f y z := by
      intro y _
      by_cases h : ∃ x ∈ a, apply e x = y
      · obtain ⟨x, hx, rfl⟩ := h
        exact ⟨_, apply_mem_codomain hff hx,
          fun x' hx' h ↦ by rw [hef.apply_inj hx' hx h], fun hn ↦ (hn x hx rfl).elim⟩
      exact ⟨∅, h0, fun x hx h' ↦ (h ⟨x, hx, h'⟩).elim, fun _ ↦ rfl⟩
    obtain ⟨g, hg, hgf, h⟩ := exists_graph_of_definable hb hc (P := R f) (by unfold R; zfdef)
      ht (fun y _ _ _ _ _ ↦ hu f y _ _)
    exact ⟨g, (mem_funsIn hb hc).mpr ⟨hg, hgf⟩, h⟩
  · intro f _ g hg k hk h k'
    exact isFunc_ext ((mem_funsIn hb hc).mp hg).2 ((mem_funsIn hb hc).mp hk).2 fun y hy ↦
      hu _ y _ _ (h y hy) (k' y hy)
  · intro f hf g hg k _ h h'
    refine isFunc_ext ((mem_funsIn ha hc).mp hf).2 ((mem_funsIn ha hc).mp hg).2 fun x hx ↦ ?_
    have hy := apply_mem_codomain hef.1 hx
    exact ((h _ hy).1 x hx rfl).symm.trans ((h' _ hy).1 x hx rfl)

/-- A function on `a ∪ {b}` is given by its restriction to `a` and its value at `b`. -/
theorem hasInjectionIn_funsIn_insert {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) :
    HasInjectionIn M (funsIn M (insert b a) c) (ZFSet.prod (funsIn M a c) c) := by
  have hi := insert_mem hb ha
  have hba := ZFSet.mem_insert b a
  refine hasInjectionIn_of_unique (P := fun f z ↦ ∃ g ∈ funsIn M a c,
    z = ZFSet.pair g (apply f b) ∧ ∀ x ∈ a, apply g x = apply f x) (funsIn_mem hi hc)
    (prod_mem (funsIn_mem ha hc) hc) (by zfdef) (fun f hf ↦ ?_) ?_ ?_
  · obtain ⟨hf, hfn⟩ := (mem_funsIn hi hc).mp hf
    obtain ⟨g, hg, hgn, h⟩ := exists_graph_of_definable (P := fun x y ↦ y = apply f x) ha hc
      (by zfdef) (fun x hx ↦ ⟨_, apply_mem_codomain hfn (ZFSet.mem_insert_of_mem _ hx), rfl⟩)
      (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
    have hg := (mem_funsIn ha hc).mpr ⟨hg, hgn⟩
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hg, apply_mem_codomain hfn hba⟩, g, hg, rfl, h⟩
  · rintro f _ _ _ _ _ ⟨g, hg, rfl, h⟩ ⟨g', hg', rfl, h'⟩
    exact congrArg (fun z ↦ ZFSet.pair z (apply f b))
      (isFunc_ext ((mem_funsIn ha hc).mp hg).2 ((mem_funsIn ha hc).mp hg').2 fun x hx ↦
        (h x hx).trans (h' x hx).symm)
  · rintro f hf f' hf' _ - ⟨g, -, rfl, h⟩ ⟨g', -, e, h'⟩
    obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp e
    refine isFunc_ext ((mem_funsIn hi hc).mp hf).2 ((mem_funsIn hi hc).mp hf').2 fun x hx ↦ ?_
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [he, (h x hx).symm.trans (h' x hx)]

/-- Currying: the functions from `a` to the functions from `b` to `c` inject into the functions from
`a × b` to `c`. -/
theorem hasInjectionIn_funsIn_curry {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) :
    HasInjectionIn M (funsIn M a (funsIn M b c)) (funsIn M (ZFSet.prod a b) c) := by
  have hF := funsIn_mem hb hc
  have hab := prod_mem ha hb
  refine hasInjectionIn_of_unique (P := fun f g ↦ ∀ x ∈ a, ∀ y ∈ b,
    apply g (ZFSet.pair x y) = apply (apply f x) y) (funsIn_mem ha hF) (funsIn_mem hab hc)
    (by zfdef) (fun f hf ↦ ?_) ?_ fun f hf f' hf' g _ h h' ↦ ?_
  · obtain ⟨hf, hfn⟩ := (mem_funsIn ha hF).mp hf
    obtain ⟨g, hg, hgn, h⟩ := exists_graph_of_definable (P := fun z w ↦ ∃ x ∈ a, ∃ y ∈ b,
      z = ZFSet.pair x y ∧ w = apply (apply f x) y) hab hc (by zfdef) (fun z hz ↦ by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ⟨_, apply_mem_codomain ((mem_funsIn hb hc).mp (apply_mem_codomain hfn hx)).2 hy, x,
          hx, y, hy, rfl, rfl⟩) (by
            rintro _ _ _ _ _ _ ⟨_, _, _, _, rfl, rfl⟩ ⟨_, _, _, _, e, rfl⟩
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
            rfl)
    refine ⟨g, (mem_funsIn hab hc).mpr ⟨hg, hgn⟩, fun x hx y hy ↦ ?_⟩
    obtain ⟨x', -, y', -, he, h⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · intro f _ g hg k hk h h'
    refine isFunc_ext ((mem_funsIn hab hc).mp hg).2 ((mem_funsIn hab hc).mp hk).2 fun z hz ↦ ?_
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact (h _ hx _ hy).trans (h' _ hx _ hy).symm
  · have hf := ((mem_funsIn ha hF).mp hf).2
    have hf' := ((mem_funsIn ha hF).mp hf').2
    exact isFunc_ext hf hf' fun x hx ↦ isFunc_ext
      ((mem_funsIn hb hc).mp (apply_mem_codomain hf hx)).2
      ((mem_funsIn hb hc).mp (apply_mem_codomain hf' hx)).2 fun y hy ↦
        (h x hx y hy).symm.trans (h' x hx y hy)

end

/-- If all members of a set `S` of subsets of `X` inject into a nonempty set `μ`, then `S` injects
into the set of functions from `μ` to `X ∪ {X}`. -/
theorem hasInjectionIn_subsets_funsIn [TransitiveModel M] {S X μ : ZFSet.{u}}
    (hS : S ∈ M) (hX : X ∈ M) (hμ : μ ∈ M)
    (hSX : ∀ A ∈ S, A ⊆ X) (h : ∀ A ∈ S, HasInjectionIn M A μ) :
    HasInjectionIn M S (funsIn M μ (insert X X)) := by
  have hi := insert_mem hX hX
  refine hasInjectionIn_of_selector (P := fun A f ↦ ∀ x ∈ X, x ∈ A ↔ ∃ i ∈ μ, apply f i = x) hS
    (funsIn_mem hμ hi) (by zfdef) (fun A hA ↦ ?_) fun A hA B hB _ _ h h' ↦ ZFSet.ext fun x ↦
      ⟨fun hx ↦ (h' x (hSX A hA hx)).mpr ((h x (hSX A hA hx)).mp hx), fun hx ↦
        (h x (hSX B hB hx)).mpr ((h' x (hSX B hB hx)).mp hx)⟩
  obtain ⟨e, he, hef⟩ := h A hA
  have hAM := trans hS hA
  obtain ⟨f, hf, hfn, hfe⟩ := exists_selector_of_definable (P := fun i x ↦
    (∃ y ∈ A, apply e y = i ∧ x = y) ∨ (∀ y ∈ A, apply e y ≠ i) ∧ x = X) hμ hi (by zfdef)
    fun i _ ↦ by
      by_cases h : ∃ y ∈ A, apply e y = i
      · obtain ⟨y, hy, h⟩ := h
        exact ⟨y, ZFSet.mem_insert_of_mem _ (hSX A hA hy), .inl ⟨y, hy, h, rfl⟩⟩
      · exact ⟨X, ZFSet.mem_insert _ _, .inr ⟨fun y hy h' ↦ h ⟨y, hy, h'⟩, rfl⟩⟩
  refine ⟨f, (mem_funsIn hμ hi).mpr ⟨hf, hfn⟩, fun x hx ↦ ⟨fun hxA ↦ ?_, ?_⟩⟩
  · refine ⟨_, apply_mem_codomain hef.1 hxA, ?_⟩
    rcases hfe _ (apply_mem_codomain hef.1 hxA) with ⟨y, hy, h, h'⟩ | ⟨h, -⟩
    · rw [h', hef.apply_inj hy hxA h]
    · exact (h x hxA rfl).elim
  · rintro ⟨i, hi, rfl⟩
    rcases hfe i hi with ⟨y, hy, -, h⟩ | ⟨-, h⟩
    · rwa [h]
    · exact (ZFSet.mem_irrefl X (h ▸ hx)).elim

end TopologyByExample.Forcing
