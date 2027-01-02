/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Countable
public import TopologyByExample.Forcing.Internal.Frechet
import TopologyByExample.Forcing.Definability.FiniteChoice
import TopologyByExample.Forcing.Definability.Pairing

/-!
# The exact choice strength of countable tightness in Cantor space

Encode a finite selection of length n by a real whose first one occurs at n.
The empty real is adherent, since every finite selection exists. A countable
subset witnessing that adherence supplies arbitrarily long selections in a
well-orderable set. Reading one entry from each gives countable choice for
sets of reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X R n i j k y : ZFSet.{u}}

private noncomputable def place (n i k : ZFSet.{u}) := pairNat (insert n n) (pairNat i k)

private theorem place_mem (hn : n ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega)
    (hk : k ∈ ZFSet.omega) : place n i k ∈ ZFSet.omega :=
  pairNat_mem_omega (ZFSet.omega_succ hn) (pairNat_mem_omega hi hk)

private theorem above (hn : n ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega)
    (hk : k ∈ ZFSet.omega) : n ∈ place n i k := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨a, ha⟩ := mem_omega_iff.mp (pairNat_mem_omega hi hk)
  unfold place
  rw [ha]
  change zfNat m ∈ pairNat (zfNat (m + 1)) (zfNat.{u} a)
  rw [pairNat_zfNat, zfNat_mem_iff]
  omega

private def First (y n : ZFSet.{u}) : Prop := n ∈ y ∧ ∀ j ∈ n, j ∉ y

private theorem first_unique (hi : i ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega)
    (h : First y i) (k : First y j) : i = j := by
  rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem hj) with e | e | e
  · exact (k.2 _ e h.1).elim
  · exact e
  · exact (h.2 _ e k.1).elim

private def Reads (y n i x : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, k ∈ x ↔ place n i k ∈ y

private def Valid (X R y : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, First y n ∧ ∀ i ∈ n, ∃ x ∈ X, ZFSet.pair i x ∈ R ∧ Reads y n i x

private theorem encode (hX : X ∈ M) (hs : ∀ x ∈ X, x ⊆ ZFSet.omega)
    (ht : ∀ i ∈ ZFSet.omega, ∃ x ∈ X, ZFSet.pair i x ∈ R) (hn : n ∈ ZFSet.omega) :
    ∃ y ∈ powersetIn M ZFSet.omega, First y n ∧ Valid X R y := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hm := trans hw hn
  have hno := isOrdinal_omega.isTransitive _ hn
  have hfin : {i | i ∈ n}.Finite := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    exact finite_zfNat m
  obtain ⟨f, hf, hfn, hf'⟩ := exists_selector_of_finite hm hfin hX
    (P := fun i x ↦ ZFSet.pair i x ∈ R) fun i hi ↦ ht i (hno hi)
  let b := ZFSet.sep (fun j ↦ ∃ i ∈ n, ∃ k ∈ apply f i, j = place n i k) ZFSet.omega
  have hb : b ∈ M := sep_mem_of_definable (by unfold place; zfdef) hw
  have hlt : ∀ j ∈ b, n ∈ j := by
    intro j hj
    obtain ⟨-, i, hi, k, hk, rfl⟩ := ZFSet.mem_sep.mp hj
    exact above hn (hno hi) (hs _ (apply_mem_codomain hfn hi) hk)
  have hfirst : First (insert n b) n := by
    refine ⟨ZFSet.mem_insert _ _, fun j hj h ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp h with rfl | hj'
    · exact ZFSet.mem_irrefl _ hj
    exact ZFSet.mem_irrefl n ((isOrdinal_omega.mem hn).isTransitive _ hj (hlt _ hj'))
  refine ⟨_, (mem_powersetIn hw).mpr ⟨insert_mem hm hb, fun j hj ↦ ?_⟩, hfirst,
    n, hn, hfirst, fun i hi ↦ ⟨_, apply_mem_codomain hfn hi, hf' i hi, fun k hk ↦ ?_⟩⟩
  · exact (ZFSet.mem_insert_iff.mp hj).elim (fun e ↦ e.symm ▸ hn)
      (fun h ↦ (ZFSet.mem_sep.mp h).1)
  constructor
  · exact fun h ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
      ⟨place_mem hn (hno hi) hk, i, hi, k, h, rfl⟩)
  intro h
  rcases ZFSet.mem_insert_iff.mp h with e | h
  · have hlt := above hn (hno hi) hk
    rw [e] at hlt
    exact (ZFSet.mem_irrefl _ hlt).elim
  obtain ⟨-, j, hj, l, hl, he⟩ := ZFSet.mem_sep.mp h
  have hl' := hs _ (apply_mem_codomain hfn hj) hl
  have he' := (pairNat_inj (ZFSet.omega_succ hn) (pairNat_mem_omega (hno hi) hk)
    (ZFSet.omega_succ hn) (pairNat_mem_omega (hno hj) hl') he).2
  obtain ⟨rfl, rfl⟩ := pairNat_inj (hno hi) hk (hno hj) hl' he'
  exact hl

private theorem extract (hX : X ∈ M) (hs : ∀ x ∈ X, x ⊆ ZFSet.omega) (hr : R ∈ M)
    {g : ZFSet.{u}} (hg : g ∈ M) (hv : ∀ i ∈ ZFSet.omega, Valid X R (apply g i))
    (hmiss : ∀ i ∈ ZFSet.omega, ∀ j ∈ insert i i, j ∉ apply g i) :
    ∃ f ∈ M, ZFSet.IsFunc ZFSet.omega X f ∧ ∀ i ∈ ZFSet.omega, ZFSet.pair i (apply f i) ∈ R := by
  let P (i x : ZFSet.{u}) := ZFSet.pair i x ∈ R ∧
    ∃ n ∈ ZFSet.omega, First (apply g i) n ∧ Reads (apply g i) n i x
  have hd : Definable2 M P := by unfold P First Reads place; zfdef
  have ht : ∀ i ∈ ZFSet.omega, ∃ x ∈ X, P i x := by
    intro i hi
    obtain ⟨n, hn, hf, h⟩ := hv i hi
    have hin : i ∈ n := by
      rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem hn) with e | e | e
      · exact e
      · exact (hmiss _ hi n (ZFSet.mem_insert_iff.mpr (.inl e.symm)) hf.1).elim
      exact (hmiss _ hi _ (ZFSet.mem_insert_of_mem _ e) hf.1).elim
    obtain ⟨x, hx, hp, hy⟩ := h i hin
    exact ⟨x, hx, hp, n, hn, hf, hy⟩
  obtain ⟨f, hf, hfn, he⟩ := exists_graph_of_definable omega_mem hX hd ht (by
    rintro i _ x hx y hy ⟨-, n, hn, h, hx'⟩ ⟨-, m, hm, k, hy'⟩
    obtain rfl := first_unique hn hm h k
    exact ZFSet.ext fun j ↦
      ⟨fun h ↦ (hy' j (hs _ hx h)).mpr ((hx' j (hs _ hx h)).mp h),
       fun h ↦ (hx' j (hs _ hy h)).mpr ((hy' j (hs _ hy h)).mp h)⟩)
  exact ⟨f, hf, hfn, fun i hi ↦ (he i hi).1⟩

/-- Countable tightness at the empty real suffices to choose from a sequence of sets of reals. -/
theorem realChoice_of_tight
    (ht : Internal.CountablyTight M (powersetIn M ZFSet.omega) (opens M ZFSet.omega)) :
    RealChoiceIn M := by
  intro X hX hs R hr h
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h0 : (∅ : ZFSet.{u}) ∈ powersetIn M ZFSet.omega :=
    (mem_powersetIn hw).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
  let A := ZFSet.sep (Valid X R) (powersetIn M ZFSet.omega)
  have ha : A ∈ M := sep_mem_of_definable (by unfold Valid First Reads place; zfdef)
    (powersetIn_mem hw)
  have had : Internal.Adherent (opens M ZFSet.omega) A ∅ := by
    intro U hu hx
    obtain ⟨F, hf, hF⟩ := ((mem_opens hw).mp hu).2 _ hx
    obtain ⟨n, hn, hn'⟩ := finSubset_omega_bounded hf
    obtain ⟨y, hy, hfirst, hv⟩ := encode hX hs h hn
    exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, hv⟩, hF y hy fun j hj ↦
      iff_of_false (hfirst.2 _ (hn' _ hj)) (ZFSet.notMem_empty _)⟩
  obtain ⟨B, hb, hc, had'⟩ := ht A
    ((mem_powersetIn (powersetIn_mem hw)).mpr ⟨ha, ZFSet.sep_subset⟩) _ h0 had
  obtain ⟨hm, hsub⟩ := (mem_powersetIn ha).mp hb
  have pick : ∀ i ∈ ZFSet.omega, ∃ y ∈ B, ∀ j ∈ insert i i, j ∉ y := by
    intro i hi
    have hf : insert i i ∈ finSubsetsIn M ZFSet.omega := by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hi
      exact mem_finSubsetsIn_of_finite hw (finite_zfNat (k + 1))
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)))
    obtain ⟨y, hy, hy'⟩ := had' _ (cylinder_open hw hf h0) (self_mem_cylinder _ h0)
    exact ⟨_, hy, fun j hj hj' ↦ ZFSet.notMem_empty j (((mem_cylinder.mp hy').2 j hj).mp hj')⟩
  obtain ⟨g, hg, hgf, he⟩ := (hc.wellOrderable hm).select hw hm (by zfdef) pick
  exact extract hX hs hr hg (fun _ hi ↦ (ZFSet.mem_sep.mp
    (hsub (apply_mem_codomain hgf hi))).2) he

/-- The exact choice hypothesis for countable tightness of Cantor space. -/
theorem cantor_tight_iff :
    Internal.CountablyTight M (powersetIn M ZFSet.omega) (opens M ZFSet.omega) ↔
      RealChoiceIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  refine ⟨realChoice_of_tight, fun h ↦ ?_⟩
  have hf := firstCountable_of_countable hw isCountableIn_omega
  have hu := hf.frechet_of_small (S := cube hw) (hasInjectionIn_refl (powersetIn_mem hw)) h
  exact hu.countablyTight (powersetIn_mem hw)

/-- Equivalently, every adherent point in Cantor space can be reached by a sequence. -/
theorem cantor_frechet_iff :
    Internal.FrechetUrysohn M (powersetIn M ZFSet.omega) (opens M ZFSet.omega) ↔ RealChoiceIn M :=
  ((firstCountable_of_countable omega_mem isCountableIn_omega).frechet_iff
    (S := cube (M := M) omega_mem)).trans cantor_tight_iff

/-- J already implies countable choice for sets of reals. -/
theorem realChoice_of_J (h : Internal.J M) : RealChoiceIn M := realChoice_of_tight (J_cantor h)

end TopologyByExample.Forcing.InternalCube
