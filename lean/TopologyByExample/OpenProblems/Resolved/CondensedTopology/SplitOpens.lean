/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.Forcing.MartinAxiom.Centred
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Sequence.BinaryAll
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Open splitting of convergent sequences by a single iterand

Use the separating poset for the entire ground Cantor space. A row protecting
the limit of a ground sequence can always be extended to protect a late term,
since its finitely many cylinders all omit the limit. Any row can be extended
to cover a late term of an injective sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OpenSplit

open TransitiveModel Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {G : Set ZFSet.{u}}
  {i x U a E f m : ZFSet.{u}}

/-- The separating poset for all the old Cantor reals. -/
abbrev OpenPoset (V : Set ZFSet.{u}) [TransitiveModel V] :=
  sepPoset V (cantorRealsIn V) cantorRealsIn_mem

/-- The open set with index `i` in the sequence coded by `U`. -/
def Covered (U i x : ZFSet.{u}) : Prop :=
  ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair i s ∈ U ∧ s ⊆ x

/-- A sequence eventually misses any cylinder that omits its limit. -/
def Converges (f x : ZFSet.{u}) : Prop :=
  ∀ s ∈ rndBinSeqs.{u}, ¬ s ⊆ x → ∀ᶠ n : ℕ in atTop, ¬ s ⊆ apply f (zfNat n)

/-- Some row of `U` splits the sequence `f`. -/
def OpenSplits (U f : ZFSet.{u}) : Prop :=
  ∃ i ∈ ZFSet.omega, (∀ m ∈ ZFSet.omega,
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ Covered U i (apply f n)) ∧
    ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ ¬ Covered U i (apply f n)

private theorem ws : ZFSet.prod ZFSet.omega rndBinSeqs.{u} ∈ V :=
  prod_mem omega_mem rndBinSeqs_mem

private theorem wx : ZFSet.prod ZFSet.omega (cantorRealsIn V) ∈ V :=
  prod_mem omega_mem cantorRealsIn_mem

/-- The finite list of cylinders is a countable colour witnessing centredness. -/
theorem sigmaCentred_openPoset : IsSigmaCentredIn V (OpenPoset V) := by
  have hA : sepA V ∈ V := sepA_mem
  have hB : sepB V (cantorRealsIn V) ∈ V := sepB_mem cantorRealsIn_mem
  have hc : IsCountableIn V (sepA V) := isCountableIn_finSubsetsIn ws
    (isCountableIn_prod omega_mem rndBinSeqs_mem isCountableIn_omega isCountableIn_rndBinSeqs)
  refine isSigmaCentredIn_of_stems hA hc
    (R := fun a p ↦ ∃ E ∈ sepB V (cantorRealsIn V), p = ZFSet.pair a E)
    (by zfdef) (fun p hp ↦ ?_) fun a ha F hF hr ↦ ?_
  · obtain ⟨a, ha, E, hE, rfl, -⟩ := exists_of_mem_sepP hp
    exact ⟨a, ha, E, hE, rfl⟩
  · obtain ⟨hsub, hfin⟩ := (mem_finSubsetsIn_iff (OpenPoset V).P_mem).mp hF
    let H (p : ZFSet.{u}) := {z | ∃ E, p = ZFSet.pair a E ∧ z ∈ E}
    have hH : (⋃ p ∈ {p | p ∈ F}, H p).Finite := by
      refine hfin.biUnion fun p hp ↦ ?_
      obtain ⟨E, hE, rfl⟩ := hr p hp
      refine (finite_of_mem_finSubsetsIn wx hE).subset ?_
      rintro z ⟨E', he, hz⟩
      exact (ZFSet.pair_inj.mp he).2.symm ▸ hz
    obtain ⟨D, hD, he⟩ := exists_mem_finSubsetsIn wx hH (by
      intro z hz
      obtain ⟨p, hp, E, rfl, hz⟩ := Set.mem_iUnion₂.mp hz
      exact subset_of_mem_finSubsetsIn wx (mem_sepP.mp (hsub hp)).2.1 hz)
    have hq : ZFSet.pair a D ∈ sepP V (cantorRealsIn V) := by
      refine mem_sepP.mpr ⟨ha, hD, fun i hi s hs his x hx ↦ ?_⟩
      obtain ⟨p, hp, E, rfl, hx⟩ := Set.mem_iUnion₂.mp ((he _).mp hx)
      exact (mem_sepP.mp (hsub hp)).2.2 i hi s hs his x hx
    refine ⟨_, hq, fun p hp ↦ ?_⟩
    obtain ⟨E, _, rfl⟩ := hr p hp
    exact sepLe_iff.mpr ⟨hq, hsub hp, fun _ h ↦ h, fun z hz ↦
      (he z).mpr (Set.mem_biUnion hp ⟨E, rfl, hz⟩)⟩

private theorem start (hG : IsGeneric (OpenPoset V) G)
    (hx : x ∈ cantorRealsIn V) : ∃ i ∈ ZFSet.omega, ∃ a E, ZFSet.pair a E ∈ G ∧
      ZFSet.pair i x ∈ E := by
  have hA : sepA V ∈ V := sepA_mem
  have hB : sepB V (cantorRealsIn V) ∈ V := sepB_mem cantorRealsIn_mem
  have hW : ZFSet.omega.{u} ∈ V := omega_mem
  have hxV := trans cantorRealsIn_mem hx
  let Q (p : ZFSet.{u}) := ∃ a ∈ sepA V, ∃ E ∈ sepB V (cantorRealsIn V),
    p = ZFSet.pair a E ∧ ∃ i ∈ ZFSet.omega, ZFSet.pair i x ∈ E
  obtain ⟨p, hpG, ⟨a, _, E, _, rfl, i, hi, he⟩, _⟩ :=
    hG.meets_definable_denseBelow hG.one_mem (Q := Q) (by unfold Q; zfdef) (by
      intro p hp _
      obtain ⟨q, hq, j, _, y, _, a, ha, E, hE, _, _, _, _, rfl, rfl, he, h⟩ :=
        exists_sepDense (N := V) (X := cantorRealsIn V) cantorRealsIn_mem (fun _ h ↦ h)
          (fun _ h ↦ h) (zfNat_mem_omega 0) hx hp
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨_, hq.mem_left, hq, a, ha, E, hE, rfl, (h.resolve_right (fun he ↦ he.1 hx)).2⟩)
  exact ⟨i, hi, a, E, hpG, he⟩

private theorem hit (hG : IsGeneric (OpenPoset V) G)
    (hi : i ∈ ZFSet.omega) (hf : f ∈ V) (hfi : IsInjection ZFSet.omega (cantorRealsIn V) f)
    (hm : m ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∃ a E, ZFSet.pair a E ∈ G ∧ Covered a i (apply f n) := by
  have hA : sepA V ∈ V := sepA_mem
  have hB : sepB V (cantorRealsIn V) ∈ V := sepB_mem cantorRealsIn_mem
  have hW : ZFSet.omega.{u} ∈ V := omega_mem
  have hS : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hiV := trans hW hi
  have hmV := trans hW hm
  let Q (p : ZFSet.{u}) := ∃ a ∈ sepA V, ∃ E ∈ sepB V (cantorRealsIn V),
    p = ZFSet.pair a E ∧ ∃ n ∈ ZFSet.omega, m ∈ n ∧ Covered a i (apply f n)
  have hd : Definable1 V Q := by unfold Q Covered; zfdef
  obtain ⟨p, hpG, ⟨a, _, E, _, rfl, n, hn, hm', he⟩, _⟩ :=
    hG.meets_definable_denseBelow hG.one_mem hd (by
      intro p hp _
      obtain ⟨a, ha, E, hE, rfl, hnc⟩ := exists_of_mem_sepP hp
      have hfin : Set.Finite {y | ZFSet.pair i y ∈ E} :=
        finite_section (finite_of_mem_finSubsetsIn wx hE)
      have hbad : Set.Finite {n : ℕ | ZFSet.pair i (apply f (zfNat n)) ∈ E} :=
        hfin.preimage (f := fun n ↦ apply f (zfNat n)) fun _ _ _ _ h ↦
          zfNat_injective (hfi.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _) h)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨n, hn, hgood⟩ := ((eventually_gt_atTop k).and
        ((eventually_all_finite hbad).mpr fun j _ ↦ eventually_ne_atTop j)).exists
      have hx := (mem_cantorRealsIn.mp (apply_mem_codomain hfi.1 (zfNat_mem_omega n))).2
      obtain ⟨l, hl⟩ := ((eventually_all_finite hfin).mpr fun y hy ↦
        eventually_separated hx (mem_cantorRealsIn.mp
          (ZFSet.pair_mem_prod.mp (subset_of_mem_finSubsetsIn wx hE hy)).2).2).exists
      let t := restrict (apply f (zfNat n)) (zfNat l)
      have ht : t ∈ rndBinSeqs := restrict_mem_rndBinSeqs_of_cantor hx l
      have htx : t ⊆ apply f (zfNat n) := fun _ h ↦ (mem_restrict.mp h).1
      have hq : ZFSet.pair (insert (ZFSet.pair i t) a) E ∈ sepP V (cantorRealsIn V) := by
        refine mem_sepP.mpr ⟨insert_mem_finSubsetsIn ws (ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩)
          ha, hE, fun j hj s hs hjs y hy ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hjs with he | hjs
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact fun h ↦ hgood n (show ZFSet.pair _ _ ∈ E from
            (hl y hy _ (isFunc_restrict hx l) htx h).symm ▸ hy) rfl
        exact hnc j hj s hs hjs y hy
      exact ⟨_, hq, sepLe_iff.mpr ⟨hq, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h⟩,
        _, mem_sepP.mp hq |>.1, E, hE, rfl, _, zfNat_mem_omega n, zfNat_mem_iff.mpr hn, t, ht,
        ZFSet.mem_insert _ _, htx⟩)
  exact ⟨n, hn, hm', a, E, hpG, he⟩

private theorem miss (hG : IsGeneric (OpenPoset V) G)
    (hi : i ∈ ZFSet.omega) (hf : f ∈ V) (hfi : IsInjection ZFSet.omega (cantorRealsIn V) f)
    (hp : ZFSet.pair a E ∈ G) (hx : ZFSet.pair i x ∈ E) (hc : Converges f x)
    (hm : m ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∀ b D, ZFSet.pair b D ∈ G → ¬ Covered b i (apply f n) := by
  have hA : sepA V ∈ V := sepA_mem
  have hB : sepB V (cantorRealsIn V) ∈ V := sepB_mem cantorRealsIn_mem
  have hW : ZFSet.omega.{u} ∈ V := omega_mem
  have hiV := trans hW hi
  have hmV := trans hW hm
  let Q (p : ZFSet.{u}) := ∃ b ∈ sepA V, ∃ D ∈ sepB V (cantorRealsIn V),
    p = ZFSet.pair b D ∧ ∃ n ∈ ZFSet.omega, m ∈ n ∧ ZFSet.pair i (apply f n) ∈ D
  have hd : Definable1 V Q := by unfold Q; zfdef
  obtain ⟨q, hqG, ⟨b, _, D, _, rfl, n, hn, hm', he⟩, _⟩ :=
    hG.meets_definable_denseBelow hp hd (by
      intro p hp hle
      obtain ⟨b, hb, D, hD, rfl, hnc⟩ := exists_of_mem_sepP hp
      have hxD := (sepLe_iff.mp hle).2.2.2 hx
      have hfin : Set.Finite {s | ZFSet.pair i s ∈ b} :=
        finite_section (finite_of_mem_finSubsetsIn ws hb)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      have hev : ∀ᶠ n : ℕ in atTop, ∀ s, ZFSet.pair i s ∈ b → ¬ s ⊆ apply f (zfNat n) := by
        refine (eventually_all_finite hfin).mpr fun s hs ↦ ?_
        have hs' := (ZFSet.pair_mem_prod.mp (subset_of_mem_finSubsetsIn ws hb hs)).2
        exact hc s hs' (hnc _ hi s hs' hs x hxD)
      obtain ⟨n, hn, hgood⟩ := ((eventually_gt_atTop k).and hev).exists
      have hq : ZFSet.pair b (insert (ZFSet.pair i (apply f (zfNat n))) D) ∈
          sepP V (cantorRealsIn V) := by
        refine mem_sepP.mpr ⟨hb, insert_mem_finSubsetsIn wx
          (ZFSet.pair_mem_prod.mpr ⟨hi, apply_mem_codomain hfi.1 (zfNat_mem_omega n)⟩)
          hD, fun j hj s hs hjs y hy ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with he | hy
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact hgood s hjs
        exact hnc j hj s hs hjs y hy
      exact ⟨_, hq, sepLe_iff.mpr ⟨hq, hp, fun _ h ↦ h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩,
        b, hb, _, (mem_sepP.mp hq).2.1, rfl, _, zfNat_mem_omega n, zfNat_mem_iff.mpr hn,
        ZFSet.mem_insert _ _⟩)
  refine ⟨n, hn, hm', fun c F hr ↦ ?_⟩
  rintro ⟨s, hs, his, hsx⟩
  obtain ⟨p, hpG, hpb, hpc⟩ := hG.directed hqG hr
  obtain ⟨d, _, H, _, rfl, hnc⟩ := exists_of_mem_sepP (hG.subset hpG)
  exact hnc i hi s hs ((sepLe_iff.mp hpc).2.2.1 his) _ ((sepLe_iff.mp hpb).2.2.2 he) hsx

/-- Splitting of old injective sequences converging to old points. -/
def SplitsOld (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u}) : Prop :=
  ∀ f ∈ V, IsInjection ZFSet.omega (cantorRealsIn V) f →
    ∀ x ∈ cantorRealsIn V, Converges f x → OpenSplits U f

/-- A single countable list of open sets in the extension splits every
old injective convergent sequence with an old limit. -/
theorem exists_splitting {M : CTM.{u}} (hG : IsGeneric (OpenPoset M.carrier) G) :
    ∃ U ∈ (M.extend _ hG).carrier, U ⊆ ZFSet.prod ZFSet.omega rndBinSeqs ∧
      SplitsOld M.carrier U := by
  let W := (M.extend _ hG).carrier
  let H := genericSet (OpenPoset M.carrier) G
  have hH : H ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hV : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hA : sepA M.carrier ∈ W := hV sepA_mem
  have hB : sepB M.carrier (cantorRealsIn M.carrier) ∈ W :=
    hV (sepB_mem cantorRealsIn_mem)
  let P (z : ZFSet.{u}) := ∃ a ∈ sepA M.carrier, ∃ E ∈ sepB M.carrier (cantorRealsIn M.carrier),
    ZFSet.pair a E ∈ H ∧ z ∈ a
  have hd : Definable1 W P := by unfold P; zfdef
  refine ⟨_, sep_mem_of_definable hd ws, ZFSet.sep_subset, fun f hf hi x hx hc ↦ ?_⟩
  obtain ⟨i, hi', a, E, hp, hix⟩ := start hG hx
  refine ⟨i, hi', fun m hm ↦ ?_, fun m hm ↦ ?_⟩
  · obtain ⟨n, hn, hmn, b, D, hb, s, hs, hbs, hsf⟩ := hit hG hi' hf hi hm
    obtain ⟨hb', hD, _⟩ := mem_sepP.mp (hG.subset hb)
    exact ⟨n, hn, hmn, s, hs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi', hs⟩,
      b, hb', D, hD, (mem_genericSet hG.subset).mpr hb, hbs⟩, hsf⟩
  · obtain ⟨n, hn, hmn, hmiss⟩ := miss hG hi' hf hi hp hix hc hm
    refine ⟨n, hn, hmn, ?_⟩
    rintro ⟨s, hs, hbs, hsf⟩
    obtain ⟨_, b, _, D, _, hb, hbs'⟩ := ZFSet.mem_sep.mp hbs
    exact hmiss b D ((mem_genericSet hG.subset).mp hb) ⟨s, hs, hbs', hsf⟩

end TopologyByExample.Forcing.OpenSplit
