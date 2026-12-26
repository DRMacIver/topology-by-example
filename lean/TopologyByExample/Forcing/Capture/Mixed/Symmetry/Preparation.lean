/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Chain
public import TopologyByExample.Forcing.Capture.Frame.Patterns.NoNew
public import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Transport
public import TopologyByExample.Forcing.Examples.CountablyClosedForcing
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.TreePoset.Iso
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# The symmetry preparation forcing

Over a ground model `M` satisfying `CH`, we force with
`R = prep(κ) × Add(ω₁, κ)` where `κ = ω₂^M`.
The first coordinate chooses a coherent system of assignments on `κ`,
and the second adds a distinct subset of `ω₁` as a token for each slot.

This forcing is countably closed and satisfies the `ℵ₂`-chain condition,
so it preserves `ω₁`, `ω₂`, `ω₃`, `CH`, and all countable subsets of
ground sets. Moreover, any internal permutation of `κ` acts on `R` as
an automorphism, moving generics to generics with identical extensions
and identical token-indexed pattern systems.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel CapturePatterns CaptureHorizontal ProperIteration

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}}
variable {A B C D E F a b c p q r s t u v w x y z α κ π : ZFSet.{u}}
variable {G G' : Set ZFSet.{u}}

/-- The token forcing `Add(ω₁, κ)` over `V`. -/
abbrev tokPoset (V : Set ZFSet.{u}) [TransitiveModel V] (κ : ZFSet.{u}) (hκ : κ ∈ V) :
    ForcingPoset V :=
  addOmega1Poset V κ hκ

/-- The combined preparation forcing `prep(κ) × Add(ω₁, κ)`. -/
def symPrep (V : Set ZFSet.{u}) [TransitiveModel V] (κ : ZFSet.{u}) (hκ : κ ∈ V) :
    ForcingPoset V :=
  prodPoset (prep hκ false) (tokPoset V κ hκ)

/-- The combined preparation is countably closed. -/
theorem symPrep_closed (hκ : κ ∈ V) : IsCountablyClosedIn V (symPrep V κ hκ) := by
  rw [isCountablyClosedIn_iff_isSigmaClosed]
  intro f hf hfun hd
  have h1 : ∀ n, (prep hκ false).Le (fst (apply f (zfNat (n + 1)))) (fst (apply f (zfNat n))) := by
    intro n
    have hle := hd n
    obtain ⟨p₁, _, q₁, _, he₁⟩ := ZFSet.mem_prod.mp hle.mem_left
    obtain ⟨p₂, _, q₂, _, he₂⟩ := ZFSet.mem_prod.mp hle.mem_right
    rw [he₁, he₂] at hle ⊢
    rw [fst_pair, fst_pair]
    exact (prodPoset_le_iff.mp hle).1
  have h2 : ∀ n,
      (tokPoset V κ hκ).Le (snd (apply f (zfNat (n + 1)))) (snd (apply f (zfNat n))) := by
    intro n
    have hle := hd n
    obtain ⟨p₁, _, q₁, _, he₁⟩ := ZFSet.mem_prod.mp hle.mem_left
    obtain ⟨p₂, _, q₂, _, he₂⟩ := ZFSet.mem_prod.mp hle.mem_right
    rw [he₁, he₂] at hle ⊢
    rw [snd_pair, snd_pair]
    exact (prodPoset_le_iff.mp hle).2
  let f₁ := ZFSet.pairSep (fun n a ↦ ∃ v ∈ ran f, ZFSet.pair n v ∈ f ∧ a = fst v)
    ZFSet.omega (prep hκ false).P
  let f₂ := ZFSet.pairSep (fun n b ↦ ∃ v ∈ ran f, ZFSet.pair n v ∈ f ∧ b = snd v)
    ZFSet.omega (tokPoset V κ hκ).P
  have hf₁_def : Definable2 V (fun n a ↦ ∃ v ∈ ran f, ZFSet.pair n v ∈ f ∧ a = fst v) := by
    have hrf := ran_mem hf
    have hfm := hf
    zfdef [definable_fst (V := V)]
  have hf₂_def : Definable2 V (fun n b ↦ ∃ v ∈ ran f, ZFSet.pair n v ∈ f ∧ b = snd v) := by
    have hrf := ran_mem hf
    have hfm := hf
    zfdef [definable_snd (V := V)]
  have h1_mem : f₁ ∈ V := pairSep_mem hf₁_def omega_mem (prep hκ false).P_mem
  have h2_mem : f₂ ∈ V := pairSep_mem hf₂_def omega_mem (tokPoset V κ hκ).P_mem
  have h1_fn : ZFSet.IsFunc ZFSet.omega (prep hκ false).P f₁ := by
    refine ⟨Filling.pairSep_subset, fun n hn ↦ ?_⟩
    obtain ⟨v, hv, hvu⟩ := hfun.2 n hn
    obtain ⟨p, hp, _, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hfun.1 hv)).2
    refine ⟨p, Filling.pair_mem_pairSep.mpr
      ⟨hn, hp, ZFSet.pair p _, mem_ran.mpr ⟨n, hv⟩, hv, (fst_pair _ _).symm⟩, fun a ha ↦ ?_⟩
    obtain ⟨v', -, hv', he⟩ := (Filling.pair_mem_pairSep.mp ha).2.2
    rw [he, hvu v' hv', fst_pair]
  have h2_fn : ZFSet.IsFunc ZFSet.omega (tokPoset V κ hκ).P f₂ := by
    refine ⟨Filling.pairSep_subset, fun n hn ↦ ?_⟩
    obtain ⟨v, hv, hvu⟩ := hfun.2 n hn
    obtain ⟨_, -, q, hq, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hfun.1 hv)).2
    refine ⟨q, Filling.pair_mem_pairSep.mpr
      ⟨hn, hq, ZFSet.pair _ q, mem_ran.mpr ⟨n, hv⟩, hv, (snd_pair _ _).symm⟩, fun b hb ↦ ?_⟩
    obtain ⟨v', -, hv', he⟩ := (Filling.pair_mem_pairSep.mp hb).2.2
    rw [he, hvu v' hv', snd_pair]
  have ha1 : ∀ n, apply f₁ (zfNat n) = fst (apply f (zfNat n)) := fun n ↦ by
    have hv := pair_apply_mem (isFunction_of_isFunc hfun)
      ((dom_eq_of_isFunc hfun).symm ▸ zfNat_mem_omega n)
    have hval := apply_mem_codomain hfun (zfNat_mem_omega n)
    obtain ⟨p, hp, q, -, he⟩ := ZFSet.mem_prod.mp hval
    have := apply_eq_of_mem (isFunction_of_isFunc h1_fn)
      (Filling.pair_mem_pairSep.mpr
        ⟨zfNat_mem_omega n, hp, _, mem_ran.mpr ⟨_, hv⟩, hv, by rw [he, fst_pair]⟩)
    rw [this, he, fst_pair]
  have ha2 : ∀ n, apply f₂ (zfNat n) = snd (apply f (zfNat n)) := fun n ↦ by
    have hv := pair_apply_mem (isFunction_of_isFunc hfun)
      ((dom_eq_of_isFunc hfun).symm ▸ zfNat_mem_omega n)
    have hval := apply_mem_codomain hfun (zfNat_mem_omega n)
    obtain ⟨p, _, q, hq, he⟩ := ZFSet.mem_prod.mp hval
    have := apply_eq_of_mem (isFunction_of_isFunc h2_fn)
      (Filling.pair_mem_pairSep.mpr
        ⟨zfNat_mem_omega n, hq, _, mem_ran.mpr ⟨_, hv⟩, hv, by rw [he, snd_pair]⟩)
    rw [this, he, snd_pair]
  have hc1 := (isCountablyClosedIn_iff_isSigmaClosed _).mp (prep_closed hκ false)
  have hc2 := (isCountablyClosedIn_iff_isSigmaClosed _).mp (addOmega1Poset_isCountablyClosed hκ)
  obtain ⟨lb1, hlb1, hb1⟩ := hc1 f₁ h1_mem h1_fn (fun n ↦ by rw [ha1, ha1]; exact h1 n)
  obtain ⟨lb2, hlb2, hb2⟩ := hc2 f₂ h2_mem h2_fn (fun n ↦ by rw [ha2, ha2]; exact h2 n)
  refine ⟨ZFSet.pair lb1 lb2, ZFSet.pair_mem_prod.mpr ⟨hlb1, hlb2⟩, fun n ↦ ?_⟩
  have hval := apply_mem_codomain hfun (zfNat_mem_omega n)
  obtain ⟨p, _, q, _, he⟩ := ZFSet.mem_prod.mp hval
  dsimp only [symPrep]
  rw [he, prodPoset_le_iff]
  have hp1 := hb1 n; rw [ha1, he, fst_pair] at hp1
  have hq2 := hb2 n; rw [ha2, he, snd_pair] at hq2
  exact ⟨hp1, hq2⟩

/-- The support of a condition in `symPrep` as a countable subset of `κ`. -/
def symSupport (p : ZFSet.{u}) : ZFSet.{u} :=
  support (fst p) ∪ ZFSet.range (fun z : dom (snd p) ↦ fst z.val)

/-- Membership in `symSupport`. -/
theorem mem_symSupport :
    α ∈ symSupport p ↔ α ∈ support (fst p) ∨ ∃ z ∈ dom (snd p), fst z = α := by
  unfold symSupport
  rw [ZFSet.mem_union, ZFSet.mem_range]
  exact or_congr_right ⟨fun ⟨⟨z, hz⟩, he⟩ ↦ ⟨z, hz, he⟩, fun ⟨z, hz, he⟩ ↦ ⟨⟨z, hz⟩, he⟩⟩

/-- `symSupport` preserves membership in the model. -/
theorem symSupport_mem (hp : p ∈ V) : symSupport p ∈ V := by
  have hs1 := support_mem (fst_mem hp)
  have hd2 := dom_mem (snd_mem hp)
  obtain ⟨B, hB, hBiff⟩ := replacement_of_definable (definable_fst (V := V)) hd2
    (fun z hz ↦ ⟨fst z, ⟨fst_mem (TransitiveModel.trans hd2 hz), rfl⟩, fun _ h ↦ h.2⟩)
  have he : ZFSet.range (fun z : dom (snd p) ↦ fst z.val) = B := by
    ext α
    rw [ZFSet.mem_range, hBiff]
    constructor
    · rintro ⟨⟨z, hz⟩, rfl⟩
      exact ⟨fst_mem (TransitiveModel.trans hd2 hz), z, hz, rfl⟩
    · rintro ⟨_, z, hz, rfl⟩
      exact ⟨⟨z, hz⟩, rfl⟩
  unfold symSupport
  rw [he]
  exact union_mem hs1 hB

/-- `symSupport` of a condition is a subset of `κ` and countable in `V`. -/
theorem symSupport_spec {hκ : κ ∈ V} (hp : p ∈ (symPrep V κ hκ).P) :
    symSupport p ⊆ κ ∧ IsCountableIn V (symSupport p) := by
  obtain ⟨a, ha, q, hq, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain ⟨hqm, hqsub, -, hqcnt⟩ := (mem_addOmega1Poset_P hκ).mp hq
  have h1s := support_sub ha
  have h1c := support_countable ha
  have h2_mem : ZFSet.range (fun z : dom q ↦ fst z.val) ∈ V := by
    obtain ⟨B, hB, hBiff⟩ := replacement_of_definable (definable_fst (V := V)) (dom_mem hqm)
      (fun z hz ↦ ⟨fst z, ⟨fst_mem (TransitiveModel.trans (dom_mem hqm) hz), rfl⟩,
        fun _ h ↦ h.2⟩)
    have he : ZFSet.range (fun z : dom q ↦ fst z.val) = B := by
      ext α; rw [ZFSet.mem_range, hBiff]
      exact ⟨fun ⟨⟨z, hz⟩, he'⟩ ↦ ⟨he' ▸ fst_mem (TransitiveModel.trans (dom_mem hqm) hz),
          z, hz, he'.symm⟩, fun ⟨_, z, hz, he'⟩ ↦ ⟨⟨z, hz⟩, he'.symm⟩⟩
    rwa [he]
  have h2s : ZFSet.range (fun z : dom q ↦ fst z.val) ⊆ κ := by
    intro α hα
    obtain ⟨⟨z, hz⟩, rfl⟩ := ZFSet.mem_range.mp hα
    obtain ⟨v, hv⟩ := mem_dom.mp hz
    obtain ⟨α', hα', γ, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hqsub hv)).1
    rwa [fst_pair]
  have h2c : IsCountableIn V (ZFSet.range (fun z : dom q ↦ fst z.val)) := by
    refine SouslinPair.countable_of_relation h2_mem (dom_mem hqm) hqcnt
      (R := fun α z ↦ α = fst z) (definable_fst.reindex (fun | 0 => 1 | 1 => 0 | _ => 0) |>.of_iff
        fun _ _ ↦ Iff.rfl)
      (fun _ hα ↦ by
        obtain ⟨⟨z, hz⟩, rfl⟩ := ZFSet.mem_range.mp hα
        exact ⟨z, hz, rfl⟩)
      (fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂.symm)
  refine ⟨fun α hα ↦ ?_, ?_⟩
  · rcases mem_symSupport.mp hα with h₁ | ⟨z, hz, rfl⟩
    · rw [fst_pair] at h₁; exact h1s h₁
    · rw [snd_pair] at hz
      exact h2s (ZFSet.mem_range.mpr ⟨⟨z, hz⟩, rfl⟩)
  · have hsub_u : symSupport (ZFSet.pair a q) =
        support a ∪ ZFSet.range (fun z : dom q ↦ fst z.val) := by
      ext β
      rw [mem_symSupport, ZFSet.mem_union, ZFSet.mem_range, fst_pair, snd_pair]
      exact or_congr_right ⟨fun ⟨z, hz, he⟩ ↦ ⟨⟨z, hz⟩, he⟩, fun ⟨⟨z, hz⟩, he⟩ ↦ ⟨z, hz, he⟩⟩
    rw [hsub_u]
    exact isCountableIn_union (support_mem (mem_prep.mp ha).1) h2_mem h1c h2c

private theorem iso_compat_symPrep {hκ : κ ∈ V} {θ K L h : ZFSet.{u}}
    (H : IsoPair V θ K L h) (hfix : ∀ x ∈ K, x ∈ L → apply h x = x)
    (hp : p ∈ (symPrep V κ hκ).P) (hpK : p ∈ K) (hq : apply h p ∈ (symPrep V κ hκ).P) :
    (symPrep V κ hκ).Compat p (apply h p) := by
  obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp hp
  have haK := (H.model₁.unpair hpK).1
  have htK := (H.model₁.unpair hpK).2
  rw [H.map_pair haK htK] at hq ⊢
  obtain ⟨a', hb, t', hu, heq_pair⟩ := ZFSet.mem_prod.mp hq
  obtain ⟨he_a, he_t⟩ := ZFSet.pair_inj.mp heq_pair
  rw [← he_a] at hb
  rw [← he_t] at hu
  -- First component: identical to `CapturePatterns.Chain.iso_compat`.
  have hc1 : (prep hκ false).Compat a (apply h a) := by
    obtain ⟨-, hs, hc, hcoh⟩ := mem_prep.mp ha
    obtain ⟨-, ht', hc', -⟩ := mem_prep.mp hb
    refine (prep_compat ha hb).mpr fun s hsa r hrb ↦ ?_
    have hrL := H.model₂.countable_subset (H.image haK) hc' hrb
    obtain ⟨s', hs'a, rfl⟩ := (H.mem_image haK hc).mp hrb
    have hsc := ((mem_assignments hκ).mp (hs hsa)).2.2.2
    have hsK := H.model₁.countable_subset haK hc hsa
    have hs'K := H.model₁.countable_subset haK hc hs'a
    obtain ⟨-, hrp, hrf, hrc⟩ := (mem_assignments hκ).mp (ht' hrb)
    refine (hcoh _ hsa _ hs'a).subset ?_
    rintro x ⟨y, z, hxy, hxz, hyz⟩
    have hxK := H.model₁.countable_subset (TreePoset.model_dom_mem H.model₁ hsK) hsc
      (mem_dom.mpr ⟨y, hxy⟩)
    have hxL := H.model₂.countable_subset (TreePoset.model_dom_mem H.model₂ hrL) hrc
      (mem_dom.mpr ⟨z, hxz⟩)
    have hz := (ZFSet.pair_mem_prod.mp (hrp hxz)).2
    have hzL : z ∈ L := apply_eq_of_mem hrf hxz ▸
      elemSubmodel_apply_mem H.mem H.regular H.right.2.2 hrL hxL hrf (mem_dom.mpr ⟨_, hxz⟩)
    have hzK := H.mem_left hzL (ordinal_mem_heredCardLtIn aleph1In_mem
      isCardinalIn_aleph1In (letters_subset hz))
    have he := H.map_pair hxK hzK
    rw [hfix x hxK hxL, hfix z hzK hzL] at he
    exact ⟨y, z, hxy, (H.mem_iff (H.model₁.pair hxK hzK) hs'K).mpr (he.symm ▸ hxz), hyz⟩
  -- Second component: agreeing values on the common domain.
  have hc2 : (tokPoset V κ hκ).Compat t (apply h t) := by
    obtain ⟨_, hts, htf, htc⟩ := (mem_addOmega1Poset_P hκ).mp ht
    obtain ⟨_, hus, huf, huc⟩ := (mem_addOmega1Poset_P hκ).mp hu
    refine addOmega1Poset_union_compat hκ ht hu fun z y₁ y₂ h₁ h₂ ↦ ?_
    have hzK : z ∈ K := by
      have hzp := mem_dom.mpr ⟨y₁, h₁⟩
      exact H.model₁.countable_subset (TreePoset.model_dom_mem H.model₁ htK) htc hzp
    have hzL : z ∈ L := by
      have hzp := mem_dom.mpr ⟨y₂, h₂⟩
      exact H.model₂.countable_subset (TreePoset.model_dom_mem H.model₂ (H.image htK)) huc hzp
    have hy₂_m : y₂ ∈ zfNat 2 := (ZFSet.pair_mem_prod.mp (hus h₂)).2
    have hy₂L : y₂ ∈ L := apply_eq_of_mem huf h₂ ▸
      elemSubmodel_apply_mem H.mem H.regular H.right.2.2 (H.image htK) hzL huf
        (mem_dom.mpr ⟨_, h₂⟩)
    have hy₂K : y₂ ∈ K := H.mem_left hy₂L (ordinal_mem_heredCardLtIn aleph1In_mem
      isCardinalIn_aleph1In (omega_subset_aleph1In
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hy₂_m)))
    have he := H.map_pair hzK hy₂K
    rw [hfix z hzK hzL, hfix y₂ hy₂K hy₂L] at he
    have h₂' : ZFSet.pair z y₂ ∈ t := (H.mem_iff (H.model₁.pair hzK hy₂K) htK).mpr (he.symm ▸ h₂)
    exact htf.2 z y₁ y₂ h₁ h₂'
  exact prod_compat hc1 hc2

/-- Under CH, `symPrep V κ hκ` satisfies the `ℵ₂`-chain condition. -/
theorem symPrep_cc (hCH : CHIn V) (hκ : κ ∈ V) : HasAleph2CC V (symPrep V κ hκ) := by
  intro A hA hanti
  by_contra hn
  obtain ⟨e, he, hi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hA aleph1In_mem hn
  have h2 : aleph2In V ∈ V := aleph2In_mem
  obtain ⟨θ, hθ, hr, h₁, hH⟩ := exists_regular_uncountable_cardinal_with (upair_mem he h2)
  have htr := heredCardLtIn_isTransitive hθ hr.1
  have heH := htr _ hH (ZFSet.mem_insert _ _)
  have h2H := htr _ hH (ZFSet.mem_insert_of_mem e (ZFSet.mem_singleton.mpr rfl))
  have hes : ({e} : ZFSet.{u}) ⊆ heredCardLtIn V θ :=
    fun _ h ↦ ZFSet.mem_singleton.mp h ▸ heH
  obtain ⟨i, hix, j, hjx, hij, K, -, L, -, h, hh, hK, hL, hs, ht, hiK, -, hiso, hmap, hfix, -⟩ :=
    exists_isomorphic_submodels_of_ch hCH hθ (singleton_mem he) hes (isCountableIn_singleton he)
      ⟨e, ZFSet.mem_singleton.mpr rfl⟩ (fun _ h ↦ htr _ h2H h)
  have H : IsoPair V θ K L h := ⟨hθ, hr, h₁, hK, hL, hh, hiso⟩
  have heK := hs (ZFSet.mem_singleton.mpr rfl)
  have heL := ht (ZFSet.mem_singleton.mpr rfl)
  have hf := isFunction_of_isFunc hi.1
  have hd : dom e = aleph2In V := dom_eq_of_isFunc hi.1
  have hep := pair_apply_mem hf (hd.symm ▸ hix : i ∈ dom e)
  have heq := pair_apply_mem hf (hd.symm ▸ hjx : j ∈ dom e)
  have ha := apply_mem_codomain hi.1 hix
  have hb := apply_mem_codomain hi.1 hjx
  have haK := elemSubmodel_apply_mem H.mem H.regular H.left.2.2 heK hiK hf (hd.symm ▸ hix)
  have hm := (H.mem_iff (H.model₁.pair hiK haK) heK).mp hep
  rw [H.map_pair hiK haK, hmap, hfix _ heK heL] at hm
  have hE := (apply_eq_of_mem hf hm).symm
  have hne : apply e i ≠ apply e j := fun h ↦
    ZFSet.mem_irrefl j ((hi.2 i hix j hjx _ hb (h ▸ hep) heq) ▸ hij)
  apply hanti.2 _ ha _ hb hne
  rw [← hE]
  exact iso_compat_symPrep H hfix (hanti.1 ha) haK (hE.symm ▸ hanti.1 hb)

/-- `symPrep` preserves `ω₁`, `ω₂`, and `ω₃` under CH. -/
theorem symPrep_alephNat (hCH : CHIn M.carrier) (hκ : κ ∈ M.carrier)
    (hG : IsGeneric (symPrep M.carrier κ hκ) G) (n : ℕ) :
    alephNatIn (M.extend _ hG).carrier n = alephNatIn M.carrier n :=
  aleph2CC_and_countablyClosed_preserves_alephNat M _ (symPrep_closed hκ) (symPrep_cc hCH hκ) hG n

/-- `symPrep` adds no new countable subsets of ground sets. -/
theorem symPrep_noNew (hκ : κ ∈ M.carrier) : NoNewReals.NoNew (symPrep M.carrier κ hκ) :=
  fun _ hG _ hA _ hX hs hc ↦ (old_countable (symPrep_closed hκ) hG hA hX hs hc).1

/-- `symPrep` preserves CH. -/
theorem symPrep_ch (hCH : CHIn M.carrier) (hκ : κ ∈ M.carrier)
    (hG : IsGeneric (symPrep M.carrier κ hκ) G) : CHIn (M.extend _ hG).carrier := by
  have hfix_sub := subset_genericExtension (symPrep M.carrier κ hκ) hG.one_mem
  have hfix_old := symPrep_noNew hκ G hG
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    symPrep_alephNat hCH hκ hG 1
  rw [CHIn, h1]
  have hpow : powersetIn (M.extend _ hG).carrier ZFSet.omega =
      powersetIn M.carrier ZFSet.omega := by
    ext x
    rw [mem_powersetIn omega_mem, mem_powersetIn omega_mem]
    exact ⟨fun ⟨hx, hs⟩ ↦ ⟨hfix_old ZFSet.omega omega_mem x hx hs
        (hasInjectionIn_of_subset hx hs), hs⟩,
      fun ⟨hx, hs⟩ ↦ ⟨hfix_sub hx, hs⟩⟩
  rw [hpow]
  obtain ⟨f, hf, hi⟩ := hCH
  exact ⟨f, hfix_sub hf, hi⟩

/-- `symPrep` preserves `2^ℵ₁ > ℵ₂` (via `ℵ₃ ↪ P(ω₁)`). -/
theorem symPrep_large (hCH : CHIn M.carrier) (hκ : κ ∈ M.carrier)
    (hG : IsGeneric (symPrep M.carrier κ hκ) G)
    (h : HasInjectionIn M.carrier (alephNatIn M.carrier 3)
      (powersetIn M.carrier (aleph1In M.carrier))) :
    HasInjectionIn (M.extend _ hG).carrier (alephNatIn (M.extend _ hG).carrier 3)
      (powersetIn (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier)) := by
  have hsub := subset_genericExtension (symPrep M.carrier κ hκ) hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    symPrep_alephNat hCH hκ hG 1
  rw [symPrep_alephNat hCH hκ hG 3, h1]
  obtain ⟨f, hf, hi⟩ := h
  have h_tr : TransitiveModel (M.extend (symPrep M.carrier κ hκ) hG).carrier :=
    (M.extend (symPrep M.carrier κ hκ) hG).model
  have h1m : aleph1In M.carrier ∈ (M.extend (symPrep M.carrier κ hκ) hG).carrier :=
    hsub aleph1In_mem
  refine hasInjectionIn_trans (M := (M.extend (symPrep M.carrier κ hκ) hG).carrier)
    (hsub (alephNatIn_mem 3)) (hsub (powersetIn_mem aleph1In_mem))
    (powersetIn_mem h1m) ⟨f, hsub hf, hi⟩
    (hasInjectionIn_of_subset (hsub (powersetIn_mem aleph1In_mem)) ?_)
  intro Y hy
  obtain ⟨hy, hs⟩ := (mem_powersetIn aleph1In_mem).mp hy
  exact (mem_powersetIn h1m).mpr ⟨hsub hy, hs⟩

end TopologyByExample.Forcing.CaptureSymmetry
