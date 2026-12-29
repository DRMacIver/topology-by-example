/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Early
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading countable sequences before a limit

At a countably bounded stage every countable sequence from a ground set already belongs
to an earlier stage. This property passes to products, and to sets of partial functions
on a countable ground set. In particular it applies to countable names for families of
tuples of reals, even when the conditions of the forcing are arbitrary ground sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel OCAZFC MillerReflect Filling

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {α : ZFSet.{u}}
  {hα : α ∈ aleph2In M.carrier} {X Y A : ZFSet.{u}}

/-- Each partial function into `X` on a countable ground domain is already in some
earlier model. -/
def Readable (hα : α ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_lt hα)) G) (X : ZFSet.{u}) : Prop :=
  ∀ C ∈ M.carrier, IsCountableIn M.carrier C →
    ∀ f ∈ (M.extend _ hG).carrier, IsFunction f → f ⊆ ZFSet.prod C X →
      ∃ β, ∃ hβ : β ∈ α, f ∈ (earlier hG hβ).carrier

variable {hG : IsGeneric (B.poset (B.index_lt hα)) G}

/-- Two sets already present below the stage are present together. -/
theorem earlier_pair {β γ u v : ZFSet.{u}} (hβ : β ∈ α) (hγ : γ ∈ α)
    (hu : u ∈ (earlier hG hβ).carrier) (hv : v ∈ (earlier hG hγ).carrier) :
    ∃ δ, ∃ hδ : δ ∈ α, u ∈ (earlier hG hδ).carrier ∧ v ∈ (earlier hG hδ).carrier := by
  have ho := isOrdinal_aleph2In.mem hα
  rcases (ho.mem hβ).mem_trichotomous (ho.mem hγ) with h | rfl | h
  · exact ⟨γ, hγ, earlier_mono hG hβ hγ ((ho.mem hγ).isTransitive _ h) hu, hv⟩
  · exact ⟨β, hβ, hu, hv⟩
  · exact ⟨β, hβ, hu, earlier_mono hG hγ hβ ((ho.mem hβ).isTransitive _ h) hv⟩

theorem readable_ground (hG : IsGeneric (B.poset (B.index_lt hα)) G)
    (hb : CountablyBounded M.carrier α) (hX : X ∈ M.carrier) : Readable hα hG X := by
  intro C hC hc f hf hfn hfs
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hx := hs hX
  refine exists_earlier (hα := hα) hG hb (prod_mem hC hX) hf hfs
    (isCountableIn_of_hasInjectionIn hf (hs hC) ?_ (hc.in_larger_model hs))
  refine hasInjectionIn_of_rel hf (hs hC) (R := fun z i ↦ ∃ x ∈ X, z = ZFSet.pair i x)
    (by zfdef) (fun z hz ↦ ?_) ?_
  · obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hfs hz)
    exact ⟨i, hi, x, hx, rfl⟩
  · rintro _ hz _ hw i ⟨x, -, rfl⟩ ⟨y, -, rfl⟩
    exact congrArg _ (hfn.2 i x y hz hw)

theorem Readable.prod (hx : Readable hα hG X) (hy : Readable hα hG Y)
    (hX : X ∈ (M.extend _ hG).carrier) (hY : Y ∈ (M.extend _ hG).carrier) :
    Readable hα hG (ZFSet.prod X Y) := by
  intro C hC hc f hf hfn hfs
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let u := ZFSet.pairSep (fun i x ↦ ∃ y ∈ Y, ZFSet.pair i (ZFSet.pair x y) ∈ f) C X
  let v := ZFSet.pairSep (fun i y ↦ ∃ x ∈ X, ZFSet.pair i (ZFSet.pair x y) ∈ f) C Y
  have hu : u ∈ (M.extend _ hG).carrier := pairSep_mem (by zfdef) (hs hC) hX
  have hv : v ∈ (M.extend _ hG).carrier := pairSep_mem (by zfdef) (hs hC) hY
  have huf : IsFunction u := by
    refine ⟨fun z hz ↦ ?_, fun i x x' h h' ↦ ?_⟩
    · obtain ⟨a, -, b, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨a, b, rfl⟩
    · obtain ⟨-, -, y, -, h⟩ := pair_mem_pairSep.mp h
      obtain ⟨-, -, y', -, h'⟩ := pair_mem_pairSep.mp h'
      exact (ZFSet.pair_inj.mp (hfn.2 _ _ _ h h')).1
  have hvf : IsFunction v := by
    refine ⟨fun z hz ↦ ?_, fun i y y' h h' ↦ ?_⟩
    · obtain ⟨a, -, b, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨a, b, rfl⟩
    · obtain ⟨-, -, x, -, h⟩ := pair_mem_pairSep.mp h
      obtain ⟨-, -, x', -, h'⟩ := pair_mem_pairSep.mp h'
      exact (ZFSet.pair_inj.mp (hfn.2 _ _ _ h h')).2
  obtain ⟨β, hβ, huβ⟩ := hx C hC hc u hu huf pairSep_subset
  obtain ⟨γ, hγ, hvγ⟩ := hy C hC hc v hv hvf pairSep_subset
  obtain ⟨δ, hδ, huδ, hvδ⟩ := earlier_pair (hα := hα) hβ hγ huβ hvγ
  let R (i z : ZFSet.{u}) := ∃ x ∈ ran u, ∃ y ∈ ran v,
    z = ZFSet.pair x y ∧ ZFSet.pair i x ∈ u ∧ ZFSet.pair i y ∈ v
  have hR : Definable2 (earlier hG hδ).carrier R := by unfold R; zfdef
  have he : f = ZFSet.pairSep R C (ZFSet.prod (ran u) (ran v)) := by
    ext z
    constructor
    · intro hz
      obtain ⟨i, hi, z, hz', rfl⟩ := ZFSet.mem_prod.mp (hfs hz)
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz'
      have h1 : ZFSet.pair i x ∈ u := pair_mem_pairSep.mpr ⟨hi, hx, y, hy, hz⟩
      have h2 : ZFSet.pair i y ∈ v := pair_mem_pairSep.mpr ⟨hi, hy, x, hx, hz⟩
      have h3 := mem_ran.mpr ⟨i, h1⟩
      have h4 := mem_ran.mpr ⟨i, h2⟩
      exact pair_mem_pairSep.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨h3, h4⟩, x, h3, y, h4, rfl, h1, h2⟩
    · intro hz
      obtain ⟨i, -, _, -, rfl, x, -, y, -, rfl, h1, h2⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨-, -, _, -, h3⟩ := pair_mem_pairSep.mp h1
      obtain ⟨-, -, _, -, h4⟩ := pair_mem_pairSep.mp h2
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (hfn.2 _ _ _ h3 h4)
      exact h3
  exact ⟨δ, hδ, he ▸ pairSep_mem hR (earlier_ground hG hδ hC)
    (prod_mem (ran_mem huδ) (ran_mem hvδ))⟩

/-- A sequence of partial functions can be read by recording its domain and the
values at pairs of arguments. -/
theorem Readable.maps (h : Readable hα hG X) (hb : CountablyBounded M.carrier α)
    (hA : A ∈ M.carrier) (hcA : IsCountableIn M.carrier A)
    (hX : X ∈ (M.extend _ hG).carrier) (hY : Y ∈ (M.extend _ hG).carrier)
    (hm : ∀ y ∈ Y, IsFunction y ∧ y ⊆ ZFSet.prod A X) : Readable hα hG Y := by
  intro C hC hc f hf hfn hfs
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hC' := hs hC
  have hA' := hs hA
  let R (z x : ZFSet.{u}) := ∃ i ∈ C, ∃ j ∈ A, z = ZFSet.pair i j ∧
    ∃ y ∈ Y, ZFSet.pair i y ∈ f ∧ ZFSet.pair j x ∈ y
  let u := ZFSet.pairSep R (ZFSet.prod C A) X
  have hu : u ∈ (M.extend _ hG).carrier :=
    pairSep_mem (by unfold R; zfdef) (prod_mem hC' hA') hX
  have huf : IsFunction u := by
    refine ⟨fun z hz ↦ ?_, fun z x x' hx hx' ↦ ?_⟩
    · obtain ⟨a, -, b, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨a, b, rfl⟩
    · obtain ⟨-, -, i, -, j, -, rfl, y, hy, hiy, hjx⟩ := pair_mem_pairSep.mp hx
      obtain ⟨-, -, _, -, _, -, he, _, -, hiy', hjx'⟩ := pair_mem_pairSep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl := hfn.2 _ _ _ hiy hiy'
      exact (hm _ hy).1.2 j _ _ hjx hjx'
  have hd : dom f ⊆ C := fun i hi ↦
    let ⟨_, hi⟩ := mem_dom.mp hi
    (ZFSet.pair_mem_prod.mp (hfs hi)).1
  obtain ⟨β, hβ, huβ⟩ := h _ (prod_mem hC hA) (isCountableIn_prod hC hA hc hcA)
    u hu huf pairSep_subset
  obtain ⟨γ, hγ, hdγ⟩ := exists_earlier (hα := hα) hG hb hC (dom_mem hf) hd
    (isCountableIn_of_subset (dom_mem hf) hC' hd (hc.in_larger_model hs))
  obtain ⟨δ, hδ, huδ, hdδ⟩ := earlier_pair (hα := hα) hβ hγ huβ hdγ
  have hAδ := earlier_ground hG hδ hA
  have hr := ran_mem huδ
  have hAr := prod_mem hAδ hr
  let S (i y : ZFSet.{u}) := ∀ j ∈ A, ∀ x ∈ ran u, ZFSet.pair j x ∈ y ↔
    ZFSet.pair (ZFSet.pair i j) x ∈ u
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hdδ (powersetIn_mem hAr)
    (P := S) (by unfold S; zfdef) fun i hi ↦ by
      have hiδ := trans hdδ hi
      exact ⟨ZFSet.pairSep (fun j x ↦ ZFSet.pair (ZFSet.pair i j) x ∈ u) A (ran u),
        (mem_powersetIn hAr).mpr ⟨pairSep_mem (by zfdef) hAδ hr, pairSep_subset⟩,
        fun j hj x hx ↦ pair_mem_pairSep.trans (by simp only [hj, hx, true_and])⟩
  refine ⟨δ, hδ, (isFunc_ext hfn.isFunc_dom_ran hgf ?_).symm ▸ hg⟩
  intro i hi
  have hiy := pair_apply_mem hfn hi
  have hy := (ZFSet.pair_mem_prod.mp (hfs hiy)).2
  ext z
  constructor
  · intro hz
    obtain ⟨j, hj, x, hx, rfl⟩ := ZFSet.mem_prod.mp ((hm _ hy).2 hz)
    have hxu : ZFSet.pair (ZFSet.pair i j) x ∈ u :=
      pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd hi, hj⟩, hx, i, hd hi, j, hj,
        rfl, _, hy, hiy, hz⟩
    exact (hgs i hi j hj x (mem_ran.mpr ⟨_, hxu⟩)).mpr hxu
  · intro hz
    obtain ⟨j, hj, x, hx, rfl⟩ := ZFSet.mem_prod.mp
      (((mem_powersetIn hAr).mp (apply_mem_codomain hgf hi)).2 hz)
    obtain ⟨-, -, _, -, _, -, he, _, -, hp, h⟩ :=
      pair_mem_pairSep.mp ((hgs i hi j hj x hx).mp hz)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (apply_eq_of_mem hfn hp).symm ▸ h

theorem Readable.countable (h : Readable hα hG X) (hb : CountablyBounded M.carrier α)
    {Z : ZFSet.{u}}
    (hZ : Z ∈ (M.extend _ hG).carrier) (hs : Z ⊆ X) (hc : IsCountableIn (M.extend _ hG).carrier Z) :
    ∃ β, ∃ hβ : β ∈ α, Z ∈ (earlier hG hβ).carrier := by
  by_cases hz : Z = ∅
  · subst Z
    obtain ⟨β, hβ⟩ := countablyBounded_nonempty hb
    exact ⟨β, hβ, empty_mem _⟩
  obtain ⟨f, hf, hff, hfs⟩ := ((isCountableIn_iff_empty_or_surj hZ).mp hc).resolve_left hz
  obtain ⟨β, hβ, hfβ⟩ := h _ omega_mem isCountableIn_omega _ hf (isFunction_of_isFunc hff)
    (isFunc_mono hff hs).1
  have he : Z = ran f := subset_antisymm (fun z hz ↦ by
    obtain ⟨i, _, hp⟩ := hfs z hz
    exact mem_ran.mpr ⟨i, hp⟩) (ran_subset_of_isFunc hff)
  exact ⟨β, hβ, he ▸ ran_mem hfβ⟩

/-- A countable relation between conditions and finite tuples of reals is present
at an earlier stage. -/
theorem exists_earlier_relation (hG : IsGeneric (B.poset (B.index_lt hα)) G)
    (hb : CountablyBounded M.carrier α) {P R : ZFSet.{u}}
    (hP : P ∈ M.carrier) (hX : X ∈ (M.extend _ hG).carrier)
    (hXs : X ⊆ omegaFunsIn (M.extend _ hG).carrier)
    (hR : R ∈ cntSubsetsIn (M.extend _ hG).carrier (ZFSet.prod P (finSeqs X))) :
    ∃ β, ∃ hβ : β ∈ α, R ∈ (earlier hG hβ).carrier := by
  have hω := omega_mem (M := M.carrier)
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hr {A : ZFSet.{u}} (hA : A ∈ M.carrier) := readable_ground (hα := hα) hG hb hA
  have hx := (hr hω).maps hb hω isCountableIn_omega (hs hω) hX fun x hx ↦
    let hxf := (mem_omegaFunsIn.mp (hXs hx)).2
    ⟨isFunction_of_isFunc hxf, hxf.1⟩
  have hF := finSeqs_mem_of_mem hX
  have hf := hx.maps hb hω isCountableIn_omega hX hF fun z hz ↦ by
    obtain ⟨n, hn, hz⟩ := mem_finSeqs.mp hz
    refine ⟨isFunction_of_isFunc hz, fun p hp ↦ ?_⟩
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hz.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hi, hx⟩
  obtain ⟨hR, hRs, hRc⟩ := (mem_cntSubsetsIn (prod_mem (hs hP) hF)).mp hR
  exact ((hr hP).prod hf (hs hP) hF).countable hb hR hRs hRc

end TopologyByExample.Forcing.LabelledPairs
