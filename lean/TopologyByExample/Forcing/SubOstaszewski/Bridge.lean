/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SubOstaszewski.Internal
public import TopologyByExample.Forcing.Layer011

/-!
# Dense systems in the universe

A dense system of neighbourhoods on `ω₁` in the sense of the universe of sets is one in the sense
of the universe as a transitive model. The first gives a sub-Ostaszewski space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- There is a dense system of neighbourhoods on `ω₁`. -/
@[expose] def ExistsDenseSystem : Prop :=
  ∃ N : (Ordinal.omega.{0} 1).ToType → ℕ → Set (Ordinal.omega.{0} 1).ToType,
    NeighbourhoodSystem.IsDenseSystem N

private theorem countable_Iio (a : (Ordinal.omega.{0} 1).ToType) : (Iio a).Countable := by
  refine MapsTo.countable_of_injOn (f := fun b ↦ (Ordinal.ToType.mk.symm b : Ordinal.{0}))
    (fun b hb ↦ ?_) (fun b _ c _ h ↦ Ordinal.ToType.mk.symm.injective (Subtype.ext h))
    (Cardinal.countable_Iio_of_lt_omega_one (Ordinal.ToType.mk.symm a).property)
  exact Ordinal.ToType.mk.symm.lt_iff_lt.mpr hb

private theorem uncountable : Uncountable (Ordinal.omega.{0} 1).ToType := by
  rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_toType, Ordinal.card_omega]
  exact Cardinal.aleph0_lt_aleph_one

/-- A dense system gives a sub-Ostaszewski space. -/
theorem ExistsDenseSystem.existsSubOstaszewskiSpace (h : ExistsDenseSystem) :
    ExistsSubOstaszewskiSpace := by
  obtain ⟨N, hN⟩ := h
  have := uncountable
  exact ⟨_, NeighbourhoodSystem.topology N hN.1, inferInstance, hN.isSubOstaszewski countable_Iio⟩

namespace Forcing.SubOstaszewski

open NeighbourhoodSystem TransitiveModel

private abbrev U : Set ZFSet.{0} := Set.univ

private abbrev W : Type := (Ordinal.omega.{0} 1).ToType

/-- The ordinal of a point. -/
private noncomputable def val (a : W) : Ordinal.{0} := (Ordinal.ToType.mk.symm a : Ordinal.{0})

private theorem coe_val (a : W) : (val a).toZFSet = toZFSetOrderIso _ a := rfl

private theorem val_lt {a b : W} : val a < val b ↔ a < b := by
  rw [← Ordinal.toZFSet_mem_toZFSet_iff, coe_val, coe_val, toZFSetOrderIso_mem_iff]

private theorem val_mem (a : W) : (val a).toZFSet ∈ aleph1In U := by
  rw [aleph1In_univ]
  exact (toZFSetOrderIso _ a).property

private theorem exists_val {z : ZFSet.{0}} (hz : z ∈ aleph1In U) : ∃ a, (val a).toZFSet = z := by
  rw [aleph1In_univ] at hz
  exact exists_toZFSetOrderIso_eq hz

private theorem val_injective : Function.Injective val := fun a b h ↦ by
  rcases lt_trichotomy a b with h' | h' | h'
  · exact ((val_lt.mpr h').ne h).elim
  · exact h'
  · exact ((val_lt.mpr h').ne h.symm).elim

private theorem countable_iff {Y : ZFSet.{0}} (hY : Y ⊆ aleph1In U) :
    IsCountableIn U Y ↔ {a : W | (val a).toZFSet ∈ Y}.Countable := by
  rw [isCountableIn_univ_iff]
  rw [card_le_aleph0_iff_countable]
  have he : (Y : Set ZFSet.{0}) = (fun a ↦ (val a).toZFSet) '' {a : W | (val a).toZFSet ∈ Y} := by
    ext z
    constructor
    · intro hz
      obtain ⟨a, rfl⟩ := exists_val (hY hz)
      exact ⟨a, hz, rfl⟩
    · rintro ⟨a, ha, rfl⟩
      exact ha
  rw [he]
  exact ⟨fun h ↦ countable_of_injective_of_countable_image
    (fun a _ b _ h ↦ val_injective (Ordinal.toZFSet_injective h)) h, fun h ↦ h.image _⟩

private theorem exists_val_ord {x : Ordinal.{0}} (hx : x < Ordinal.omega.{0} 1) :
    ∃ a, val a = x := by
  obtain ⟨a, ha⟩ := exists_val (z := x.toZFSet) (by
    rw [aleph1In_univ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hx)
  exact ⟨a, Ordinal.toZFSet_injective ha⟩

private theorem val_lt_omega (a : W) : val a < Ordinal.omega.{0} 1 :=
  (Ordinal.ToType.mk.symm a).property

private theorem system_of_code {T : ZFSet.{0}} (h : IsSystem (sys T)) :
    IsSystem fun (a : W) n ↦ val ⁻¹' sys T (val a) n := by
  intro a
  have ha := h (val a)
  refine ⟨ha.mem, fun {n b} hb ↦ not_lt.mp fun hlt ↦ (ha.le hb).not_gt (val_lt.mpr hlt),
    fun hmn ↦ preimage_mono (ha.anti hmn), fun {b} hb ↦ ?_, fun m n ↦ ?_⟩
  · obtain ⟨n, hn⟩ := ha.disjoint (val_lt.mpr hb)
    exact ⟨n, hn.preimage _⟩
  · obtain ⟨s, hs, he⟩ := ha.sdiff m n
    have hinj : Function.Injective (Prod.map val id : W × ℕ → Ordinal.{0} × ℕ) :=
      val_injective.prodMap Function.injective_id
    refine ⟨s.preimage _ hinj.injOn, fun p hp ↦ ?_, ?_⟩
    · exact val_lt.mp (hs _ (Finset.mem_preimage.mp hp))
    ext x
    have hx := Set.ext_iff.mp he (val x)
    simp only [mem_iUnion, exists_prop] at hx
    simp only [mem_iUnion, exists_prop, Finset.mem_preimage]
    refine hx.trans ⟨?_, fun ⟨p, hp, h⟩ ↦ ⟨_, hp, h⟩⟩
    rintro ⟨p, hp, h⟩
    obtain ⟨b, hb⟩ := exists_val_ord ((hs p hp).trans (val_lt_omega a))
    have hbp : Prod.map val id (b, p.2) = p := Prod.ext hb rfl
    exact ⟨(b, p.2), hbp.symm ▸ hp, show val x ∈ sys T (val b) p.2 from hb.symm ▸ h⟩

/-- The code of a system. -/
private noncomputable def code (N : W → ℕ → Set W) : ZFSet.{0} :=
  ZFSet.sep (fun p ↦ ∃ a, p = ZFSet.pair (val a).toZFSet
    (ZFSet.sep (fun q ↦ ∃ n b, b ∈ N a n ∧ q = ZFSet.pair (zfNat n) (val b).toZFSet)
      (ZFSet.prod ZFSet.omega (aleph1In U)))) (ZFSet.prod (aleph1In U) (rows U))

private theorem isFunc_code (N : W → ℕ → Set W) : ZFSet.IsFunc (aleph1In U) (rows U) (code N) := by
  refine ⟨ZFSet.sep_subset, fun z hz ↦ ?_⟩
  obtain ⟨a, rfl⟩ := exists_val hz
  refine ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, (mem_powersetIn (mem_univ _)).mpr
    ⟨mem_univ _, ZFSet.sep_subset⟩⟩, a, rfl⟩, fun y hy ↦ ?_⟩
  obtain ⟨-, b, hb⟩ := ZFSet.mem_sep.mp hy
  obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp hb
  rw [val_injective (Ordinal.toZFSet_injective h₁)]

private theorem nb_code {N : W → ℕ → Set W} {a b : W} {n : ℕ} :
    Nb (code N) (val a).toZFSet (zfNat n) (val b).toZFSet ↔ b ∈ N a n := by
  constructor
  · rintro ⟨r, -, har, hb⟩
    obtain ⟨-, a', ha⟩ := ZFSet.mem_sep.mp har
    obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp ha
    obtain ⟨-, n', b', hb', hp⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨h₂, h₃⟩ := ZFSet.pair_inj.mp hp
    rwa [val_injective (Ordinal.toZFSet_injective h₁), zfNat_injective h₂,
      val_injective (Ordinal.toZFSet_injective h₃)]
  · intro hb
    obtain ⟨r, hr, -⟩ := (isFunc_code N).2 _ (val_mem a)
    refine ⟨r, mem_ran.mpr ⟨_, hr⟩, hr, ?_⟩
    obtain ⟨-, a', ha⟩ := ZFSet.mem_sep.mp hr
    obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp ha
    rw [val_injective (Ordinal.toZFSet_injective h₁)] at hb
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, val_mem b⟩, n, b, hb, rfl⟩

private theorem code_mem {N : W → ℕ → Set W} {a n b : ZFSet.{0}} (h : Nb (code N) a n b) :
    a ∈ aleph1In U ∧ b ∈ aleph1In U := by
  obtain ⟨r, -, har, hb⟩ := h
  obtain ⟨ha, hr⟩ := ZFSet.pair_mem_prod.mp ((isFunc_code N).1 har)
  exact ⟨ha, (ZFSet.pair_mem_prod.mp (((mem_powersetIn (mem_univ _)).mp hr).2 hb)).2⟩

private theorem sys_code {N : W → ℕ → Set W} (hN : IsSystem N) (a : W) (n : ℕ) :
    sys (code N) (val a) n = val '' N a n := by
  ext x
  constructor
  · rintro (rfl | hx)
    · exact ⟨a, (hN a).mem n, rfl⟩
    · obtain ⟨b, hb⟩ := exists_val (code_mem hx).2
      rw [← hb] at hx
      exact ⟨b, nb_code.mp hx, Ordinal.toZFSet_injective hb⟩
  · rintro ⟨b, hb, rfl⟩
    exact Or.inr (nb_code.mpr hb)

private theorem system_code {N : W → ℕ → Set W} (hN : IsSystem N) : IsSystem (sys (code N)) := by
  classical
  refine isSystem_sys (d := Ordinal.omega.{0} 1) (fun a n b h ↦ aleph1In_univ ▸ (code_mem h).1)
    fun a ha ↦ ?_
  obtain ⟨a, rfl⟩ := exists_val_ord ha
  refine ⟨fun n ↦ Or.inl rfl, fun {n b} hb ↦ ?_, fun {m n} hmn ↦ ?_, fun {b} hb ↦ ?_, fun m n ↦ ?_⟩
  · rw [sys_code hN] at hb
    obtain ⟨b, hb, rfl⟩ := hb
    exact not_lt.mp fun hlt ↦ ((hN a).le hb).not_gt (val_lt.mp hlt)
  · rw [sys_code hN, sys_code hN]
    exact image_mono ((hN a).anti hmn)
  · obtain ⟨b, rfl⟩ := exists_val_ord (hb.trans ha)
    obtain ⟨n, hn⟩ := (hN a).disjoint (val_lt.mp hb)
    refine ⟨n, ?_⟩
    rw [sys_code hN, sys_code hN]
    exact (disjoint_image_iff val_injective).mpr hn
  · obtain ⟨s, hs, he⟩ := (hN a).sdiff m n
    refine ⟨s.image (Prod.map val id), fun p hp ↦ ?_, ?_⟩
    · obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
      exact val_lt.mpr (hs q hq)
    · rw [sys_code hN, sys_code hN, ← image_sdiff val_injective, he, image_iUnion₂,
        Finset.set_biUnion_finset_image]
      exact iUnion₂_congr fun p _ ↦ (sys_code hN _ _).symm

/-- The internal notion of a dense system agrees in the universe with the external one. -/
theorem existsDenseSystemIn_univ_iff :
    ExistsDenseSystemIn (Set.univ : Set ZFSet.{0}) ↔ ExistsDenseSystem := by
  constructor
  · rintro ⟨T, -, -, hself, hT, hd⟩
    refine ⟨_, system_of_code hT, fun Y hY ↦ ?_⟩
    let y := ZFSet.sep (fun z ↦ ∃ a ∈ Y, z = (val a).toZFSet) (aleph1In U)
    have hy (a : W) : (val a).toZFSet ∈ y ↔ a ∈ Y := by
      refine ZFSet.mem_sep.trans ⟨?_, fun ha ↦ ⟨val_mem a, a, ha, rfl⟩⟩
      rintro ⟨-, b, hb, he⟩
      rwa [val_injective (Ordinal.toZFSet_injective he)]
    obtain ⟨c, hc, h⟩ := hd y (mem_univ _) ZFSet.sep_subset (by
      rw [countable_iff ZFSet.sep_subset]
      rwa [show {a : W | (val a).toZFSet ∈ y} = Y from Set.ext hy])
    obtain ⟨c, rfl⟩ := exists_val hc
    refine ⟨c, fun a ha n ↦ ?_⟩
    obtain ⟨b, hb, hab⟩ := h _ (val_mem a) (Ordinal.toZFSet_mem_toZFSet_iff.mpr (val_lt.mpr ha)) _
      (zfNat_mem_omega n)
    obtain ⟨b, rfl⟩ := exists_val (ZFSet.sep_subset hb)
    exact ⟨b, Or.inr hab, (hy b).mp hb⟩
  · rintro ⟨N, hN, hd⟩
    refine ⟨code N, mem_univ _, isFunc_code N, fun a ha n hn ↦ ?_, system_code hN,
      fun Y _ hYs hY ↦ ?_⟩
    · obtain ⟨a, rfl⟩ := exists_val ha
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact nb_code.mpr ((hN a).mem n)
    rw [countable_iff hYs] at hY
    obtain ⟨c, hc⟩ := hd _ hY
    refine ⟨_, val_mem c, fun a ha hca n hn ↦ ?_⟩
    obtain ⟨a, rfl⟩ := exists_val ha
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨b, hb, hbY⟩ := hc a (val_lt.mp (Ordinal.toZFSet_mem_toZFSet_iff.mp hca)) n
    exact ⟨_, hbY, nb_code.mpr hb⟩

end Forcing.SubOstaszewski

end TopologyByExample
