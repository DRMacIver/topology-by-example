/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Deciders
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Localization

/-!
# Reading the table from the finite covers

Choose a cover at each coordinate. Its decisions put at most as many
labels into a slalom as there are members of the cover. Below the chosen
refinement these labels are forced by a dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {J m p r X D E γ L j S : ZFSet.{u}} {l : ℕ} {w : ℕ → ℕ}

/-- Choose all covers inside the model. -/
theorem Localized.choose (h : Localized V m γ E r) (hj : Forest V J) (hm : m ∈ ZFSet.omega)
    (hγ : γ ∈ V) (he : E ∈ V) (hr : ZFSet.IsFunc m J r)
    (hE : ∀ j ∈ ZFSet.omega.{u}, Predense J m (apply E j)) :
    ∃ L ∈ V, ∀ j ∈ ZFSet.omega.{u}, apply L j ⊆ apply E j ∧
      HasInjectionIn V (apply L j) (apply γ j) ∧ Covers V m r (apply L j) := by
  have hrv := func_mem hm hj.mem hr
  have hd : Definable2 V fun j A ↦ A ⊆ apply E j ∧ HasInjectionIn V A (apply γ j) ∧
      Covers V m r A := by
    zfdef [def_app, app_mem, definable_hasInjectionIn, definable_covers hm]
  have hf := funs_mem hm hj.mem
  obtain ⟨L, hl, -, h⟩ := exists_selector_of_definable omega_mem (powersetIn_mem hf) hd
    fun j hj ↦ by
      obtain ⟨A, ha, hs, hi, hc⟩ := h j hj
      exact ⟨A, (mem_powersetIn hf).mpr ⟨ha, fun _ he ↦
        ZFSet.mem_funs.mpr ((hE _ hj).1 _ (hs he))⟩, hs, hi, hc⟩
  exact ⟨L, hl, h⟩

/-- The labels read from the covers form a slalom. -/
theorem read_labels (hD : Table Q p X D) (hw : Width V w γ) (hl : L ∈ V)
    (hL : ∀ j ∈ ZFSet.omega.{u}, HasInjectionIn V (apply L j) (apply γ j)) :
    ∃ S, Slim V X w S ∧ ∀ j ∈ ZFSet.omega.{u}, ∀ d ∈ apply L j,
      ∀ x, ZFSet.pair d (ZFSet.pair j x) ∈ D → ZFSet.pair j x ∈ S := by
  have hd := hD.mem
  let R (j x : ZFSet.{u}) := ∃ d ∈ apply L j, ZFSet.pair d (ZFSet.pair j x) ∈ D
  let S := ZFSet.pairSep R ZFSet.omega X
  have hr : Definable2 V R := by unfold R; zfdef [def_app, app_mem]
  refine ⟨S, ⟨pairSep_mem hr omega_mem hD.set, Filling.pairSep_subset, fun n ↦ ?_⟩,
    fun _ hj _ hd _ he ↦ pair_mem_pairSep.mpr
      ⟨hj, (hD.sub _ _ _ he).2.2, _, hd, he⟩⟩
  have h (x) (hx : x ∈ slice S n) : R (zfNat n) x := (pair_mem_pairSep.mp hx).2.2
  unfold R at h
  choose! f hf h' using h
  have hs := size_le_of_injection (hL _ (zfNat_mem_omega n))
  rw [apply_eq_of_mem (isFunction_of_isFunc hw.func) (hw.val n), size_zfNat] at hs
  refine (Set.encard_le_encard_of_injOn (f := f) (fun _ hx ↦ hf _ hx) ?_).trans hs
  intro x hx y hy he
  exact hD.uniq _ _ _ _ (h' _ hx) (he.symm ▸ h' _ hy)

/-- A finite cover by deciders gives dense decisions in the corresponding list. -/
theorem cover_hit (hj : Forest V J) (hD : Table (hj.power l) p X D)
    (hr : (hj.power l).Le r p) (hc : Covers V (zfNat l) r (apply L j))
    (hd : ∀ d ∈ apply L j, Decider J (zfNat l) p X D j d)
    (h : ∀ d ∈ apply L j, ∀ x, ZFSet.pair d (ZFSet.pair j x) ∈ D → ZFSet.pair j x ∈ S) :
    Hit (hj.power l) D r S j := by
  intro s hs
  obtain ⟨hsf, -, hle⟩ := hj.le_iff.mp hs
  obtain ⟨d, hd', hh⟩ := hc.predense hj hsf hle
  obtain ⟨t, ht, hts, htd⟩ := hh.witness (zfNat_mem_omega l)
  have htp := hts.trans (hj.le_iff.mp (hs.trans hr)).2.2
  have hdp : Compatible J (zfNat l) d p :=
    fun _ hi ↦ ⟨_, apply_mem_codomain ht hi, htd _ hi, htp _ hi⟩
  obtain ⟨x, -, hx⟩ := (hd d hd').resolve_right (fun he ↦ he hdp)
  have hdf := hj.mem_power.mp (hD.sub _ _ _ hx).1
  exact ⟨t, hj.le_iff.mpr ⟨ht, hsf, hts⟩, x, hD.down _ _ _ _ hx
    (hj.le_iff.mpr ⟨ht, hdf, htd⟩), h d hd' x hx⟩

namespace Construction

variable (c : Construction V)

/-- Below any starting condition, a single slalom is hit at every coordinate. -/
theorem hits (hw : Width V w γ) (hg : Grows w) (h₁ : ∀ n, 1 ≤ w n)
    (hD : Table (c.forest.power l) p X D) (hp : p ∈ (c.forest.power l).P) :
    ∃ r, (c.forest.power l).Le r p ∧ ∃ S, Slim V X w S ∧
      ∀ j ∈ ZFSet.omega.{u}, Hit (c.forest.power l) D r S j := by
  have hm := zfNat_mem_omega.{u} l
  have hpf := c.forest.mem_power.mp hp
  obtain ⟨E, he, hE⟩ := deciders c.forest hD hp
  obtain ⟨r, hr, hle, hloc⟩ := c.localize hm hpf hw.mem (growing hw hg h₁) he
    fun _ hj ↦ (hE _ hj).1
  have hrp := c.forest.le_iff.mpr ⟨hr, hpf, hle⟩
  obtain ⟨L, hl, hL⟩ := hloc.choose c.forest hm hw.mem he hr fun _ hj ↦ (hE _ hj).1
  obtain ⟨S, hs, h⟩ := read_labels hD hw hl fun _ hj ↦ (hL _ hj).2.1
  exact ⟨r, hrp, S, hs, fun j hj ↦ cover_hit c.forest hD hrp (hL j hj).2.2
    (fun _ hd ↦ (hE _ hj).2 _ ((hL _ hj).1 hd)) (h _ hj)⟩

/-- Every finite power has the slalom property. -/
theorem slalom {G : Set ZFSet.{u}} (hG : IsGeneric (c.forest.power l) G) :
    Slalom V (genericExtension V (c.forest.power l).P G) :=
  slalom_of_hit hG fun _ _ hw hg h₁ _ _ _ hD hp ↦ c.hits hw hg h₁ hD hp

end Construction

end TopologyByExample.Forcing.CaptureVertices
