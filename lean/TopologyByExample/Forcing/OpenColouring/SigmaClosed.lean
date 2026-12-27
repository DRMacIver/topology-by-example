/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.OpenColouring.Statement
public import TopologyByExample.Forcing.Preservation.CountablyClosed
import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
import TopologyByExample.Forcing.Cardinals.DefinableInjection
import TopologyByExample.Forcing.OpenColouring.BadSlices
import TopologyByExample.Forcing.OpenColouring.Covers

/-!
# Open colourings in extensions by countably closed posets

Let `X` be a set of reals with an open colouring. The closure of a set without coloured pairs has no
coloured pairs either, and it is given by a set of finite sequences. A countably closed poset adds
no countable sequence of such sets. So a countable cover of `X` by sets without coloured pairs in
the extension gives a cover of this kind in the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open CaptureVertices TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- A countably closed poset adds no subsets of a countable set. -/
theorem IsSigmaClosed.mem_of_subset_countable (hP : IsSigmaClosed M.carrier P)
    (hG : IsGeneric P G) {A S : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hAc : IsCountableIn M.carrier A) (hS : S ∈ (M.extend P hG).carrier) (hSA : S ⊆ A) :
    S ∈ M.carrier := by
  obtain ⟨e, he, hei⟩ := hAc
  have hω := omega_mem (M := M.carrier)
  have he' : e ∈ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem he
  let R := ZFSet.sep (fun n ↦ ∃ a ∈ S, ZFSet.pair a n ∈ e) ZFSet.omega
  have hR : R ∈ M.carrier := by
    refine ((mem_powersetIn hω).mp (sigmaClosed_powersetIn_omega_eq M P hP hG ▸
      (mem_powersetIn omega_mem).mpr ⟨?_, ZFSet.sep_subset⟩)).1
    exact sep_mem_of_definable (M := (M.extend P hG).carrier) (by zfdef) omega_mem
  convert sep_mem_of_definable (M := M.carrier) (P := fun a ↦ ∃ n ∈ R, ZFSet.pair a n ∈ e)
    (by zfdef) hA using 1
  refine ZFSet.ext fun a ↦ ⟨fun ha ↦ ?_, fun ha ↦ ?_⟩
  · obtain ⟨n, hn, -⟩ := hei.1.2 a (hSA ha)
    exact ZFSet.mem_sep.mpr ⟨hSA ha, n, ZFSet.mem_sep.mpr
      ⟨(ZFSet.pair_mem_prod.mp (hei.1.1 hn)).2, a, ha, hn⟩, hn⟩
  · obtain ⟨haA, n, hn, han⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨hnω, b, hb, hbn⟩ := ZFSet.mem_sep.mp hn
    exact hei.2 a haA b (hSA hb) n hnω han hbn ▸ hb

/-- A pair of the first colour is given by initial segments with no common extension. -/
private theorem exists_segments {B x y : ZFSet.{u}} (h : OCAOpenPair B x y)
    (hx : ZFSet.IsFunc ZFSet.omega ZFSet.omega x) (hy : ZFSet.IsFunc ZFSet.omega ZFSet.omega y)
    (hne : x ≠ y) : ∃ s ∈ finSeqs ZFSet.omega, ∃ t ∈ finSeqs ZFSet.omega, s ⊆ x ∧ t ⊆ y ∧
      ∀ x' y', s ⊆ x' → t ⊆ y' → OCAOpenPair B x' y' ∧ (IsFunction x' → x' ≠ y') := by
  obtain ⟨s, hs, t, ht, hst, hsx, hty⟩ := h
  obtain ⟨a, ha, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨b, hb, htf⟩ := mem_finSeqs.mp ht
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  -- a number at which the two functions differ
  obtain ⟨k, v, w, hxk, hyk, hvw⟩ : ∃ k : ℕ, ∃ v w, ZFSet.pair (zfNat k) v ∈ x ∧
      ZFSet.pair (zfNat k) w ∈ y ∧ v ≠ w := by
    by_contra! hno
    refine hne (ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩)
    · obtain ⟨n, hn, v, -, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hz)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨w, hw, -⟩ := hy.2 _ hn
      exact hno k v w hz hw ▸ hw
    · obtain ⟨n, hn, w, -, rfl⟩ := ZFSet.mem_prod.mp (hy.1 hz)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨v, hv, -⟩ := hx.2 _ hn
      exact hno k v w hv hz ▸ hv
  let N := max (max a b) (k + 1)
  have hkN : zfNat.{u} k ∈ zfNat N := zfNat_mem_iff.mpr (by omega)
  obtain ⟨h₁, -, h₂, h₃⟩ := oca_restrict_omega hx (zfNat_mem_omega N)
  obtain ⟨h₁', -, h₂', h₃'⟩ := oca_restrict_omega hy (zfNat_mem_omega N)
  refine ⟨_, h₁, _, h₁', h₂, h₂', fun x' y' hx' hy' ↦ ⟨⟨s, hs, t, ht, hst, fun _ hz ↦ hx' (h₃ s hs
    hsx ?_ hz), fun _ hz ↦ hy' (h₃' t ht hty ?_ hz)⟩, fun hf he ↦ hvw ?_⟩⟩
  · exact (dom_eq_of_isFunc hsf).symm ▸ zfNat_subset_iff.mpr (by omega)
  · exact (dom_eq_of_isFunc htf).symm ▸ zfNat_subset_iff.mpr (by omega)
  · exact hf.2 _ v w (hx' (pair_mem_restrict.mpr ⟨hxk, hkN⟩))
      (he ▸ hy' (pair_mem_restrict.mpr ⟨hyk, hkN⟩))

/-- A countably closed poset does not make a set of reals `σ`-homogeneous for an open colouring. -/
theorem sigmaClosed_preserves_not_ocaSigmaK1HomIn (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hP : IsSigmaClosed M.carrier P) (hG : IsGeneric P G) {X B : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hXs : X ⊆ funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hn : ¬ OCASigmaK1HomIn M.carrier X B) : ¬ OCASigmaK1HomIn (M.extend P hG).carrier X B := by
  rintro ⟨C, hC, hCf, hcov, hhom⟩
  have hω := omega_mem (M := M.carrier)
  have hS := finSeqs_mem_of_mem hω
  have hXG : X ∈ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem hX
  have hSG := finSeqs_mem_of_mem (omega_mem (M := (M.extend P hG).carrier))
  have hωG := omega_mem (M := (M.extend P hG).carrier)
  have hf {x : ZFSet.{u}} (hx : x ∈ X) := ((mem_funsIn hω hω).mp (hXs hx)).2
  -- the finite sequences which begin a member of the `n`-th set
  let W := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ s ∈ finSeqs ZFSet.omega, z = ZFSet.pair n s ∧
    ∃ x ∈ apply C n, s ⊆ x) (ZFSet.prod ZFSet.omega (finSeqs ZFSet.omega))
  have hW : W ∈ M.carrier := by
    refine hP.mem_of_subset_countable hG (prod_mem hω hS)
      (isCountableIn_prod hω hS isCountableIn_omega isCountableIn_finSeqs_omega) ?_ ZFSet.sep_subset
    exact sep_mem_of_definable (M := (M.extend P hG).carrier) (by zfdef [def_app, app_mem])
      (prod_mem hωG hSG)
  have hWm {n s : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hs : s ∈ finSeqs ZFSet.omega) :
      ZFSet.pair n s ∈ W ↔ ∃ x ∈ apply C n, s ⊆ x := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, n', _, s', _, he, h⟩ ↦ ?_, fun h ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩, n, hn, s, hs, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  -- the closures of these sets
  let R (F n : ZFSet.{u}) : Prop :=
    ∀ x ∈ X, x ∈ F ↔ ∀ s ∈ finSeqs ZFSet.omega, s ⊆ x → ZFSet.pair n s ∈ W
  have hR : Definable2 M.carrier R := by
    unfold R
    zfdef
  let D := ZFSet.sep (fun F ↦ ∃ n ∈ ZFSet.omega, R F n) (powersetIn M.carrier X)
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef [hR]) (powersetIn_mem hX)
  have hDX {F : ZFSet.{u}} (hF : F ∈ D) : F ⊆ X :=
    ((mem_powersetIn hX).mp (ZFSet.mem_sep.mp hF).1).2
  refine hn (oca_sigmaK1HomIn_of_countable_cover hX hD (SouslinPair.countable_of_relation hD hω
    isCountableIn_omega hR (fun F hF ↦ (ZFSet.mem_sep.mp hF).2) fun F hF F' hF' n _ h h' ↦
      ZFSet.ext fun x ↦ ⟨fun hx ↦ (h' x (hDX hF hx)).mpr ((h x (hDX hF hx)).mp hx),
        fun hx ↦ (h x (hDX hF' hx)).mpr ((h' x (hDX hF' hx)).mp hx)⟩) (fun x hx ↦ ?_)
    fun F hF x hx y hy hne ho ↦ ?_)
  · obtain ⟨n, hn, hxn⟩ := hcov x hx
    have hF : ZFSet.sep (fun x ↦ ∀ s ∈ finSeqs ZFSet.omega, s ⊆ x → ZFSet.pair n s ∈ W) X ∈
        M.carrier := by
      have hnM := trans hω hn
      exact sep_mem_of_definable (by zfdef) hX
    exact ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hX).mpr ⟨hF, ZFSet.sep_subset⟩, n, hn,
      fun z hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩, ZFSet.mem_sep.mpr
        ⟨hx, fun s hs hsx ↦ (hWm hn hs).mpr ⟨x, hxn, hsx⟩⟩⟩
  · obtain ⟨-, n, hn, hR⟩ := ZFSet.mem_sep.mp hF
    have hxX := hDX hF hx
    have hyX := hDX hF hy
    obtain ⟨s, hs, t, ht, hsx, hty, h⟩ := exists_segments ho (hf hxX) (hf hyX) hne
    obtain ⟨x', hx', hsx'⟩ := (hWm hn hs).mp ((hR x hxX).mp hx s hs hsx)
    obtain ⟨y', hy', hty'⟩ := (hWm hn ht).mp ((hR y hyX).mp hy t ht hty)
    have hxX' := ((mem_powersetIn hXG).mp (apply_mem_codomain hCf hn)).2 hx'
    obtain ⟨ho', hne'⟩ := h x' y' hsx' hty'
    exact hhom n hn x' hx' y' hy' (hne' (isFunction_of_isFunc (hf hxX'))) ho'

end TopologyByExample.Forcing
