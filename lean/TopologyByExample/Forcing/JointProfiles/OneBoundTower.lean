/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Borel
public import TopologyByExample.Forcing.JointProfiles.OneBoundModels
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.CreatureTower.Bounds
import TopologyByExample.Forcing.CreatureTower.Decode

/-!
# Localisation below one bound along a tower

The generic set added by a selective coideal is sparse: for each function `h` of the ground model,
almost all of its elements `k` are followed by an element larger than `h k`. If a larger model
localises the functions bounded by the next element of the generic set, then the restriction to the
generic set gives localisation below one bound. So this principle holds after an iteration of
length `ω₂` which adds a tower and localises functions along its sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Filter

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias PPointLimit PartitionForcing ProperPreservation CreatureQSet
  ProperIteration

private theorem pairSep_sub {p : ZFSet.{u} → ZFSet.{u} → Prop} {a b : ZFSet.{u}} :
    ZFSet.pairSep p a b ⊆ ZFSet.prod a b := fun z hz ↦ by
  obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩

private theorem pairSep_iff {p : ZFSet.{u} → ZFSet.{u} → Prop} {a b x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ ZFSet.pairSep p a b ↔ x ∈ a ∧ y ∈ b ∧ p x y := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hx, hy, h⟩ ↦ ⟨_, hx, _, hy, rfl, h⟩⟩
  rintro ⟨_, hx, _, hy, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hx, hy, h⟩

/-- Compositions of functions of a model belong to the model. -/
private theorem exists_comp {V : Set ZFSet.{u}} [TransitiveModel V] {f g : ℕ → ℕ}
    {φ γ : ZFSet.{u}} (hf : Width V f φ) (hg : Width V g γ) :
    ∃ ε, Width V (fun n ↦ f (g n)) ε := by
  have := hf.mem
  have := hg.mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  refine exists_width (R := fun n m ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ γ ∧
    ZFSet.pair a m ∈ φ) (by zfdef) fun n m ↦ ⟨?_, ?_⟩
  · rintro ⟨a, -, ha, hm⟩
    rw [hg.eq ha] at hm
    exact zfNat_injective (hf.eq hm)
  · rintro rfl
    exact ⟨_, zfNat_mem_omega _, hg.val n, hf.val _⟩

section Generic

variable {N : CTM.{u}} {H : ZFSet.{u}} {hH : Coideal N.carrier H} {G : Set ZFSet.{u}}
  (hG : IsGeneric (towerPoset hH) G)

/-- Members of the coideal have sparse subsets in the coideal. -/
private theorem exists_sparse {N : Set ZFSet.{u}} [TransitiveModel N] {H X : ZFSet.{u}}
    (hH : Coideal N H) {h : ℕ → ℕ} {η : ZFSet.{u}} (hη : Width N h η) (hX : X ∈ H) :
    ∃ Y ∈ H, Y ⊆ X ∧ ∀ a ∈ Y, ∀ k ∈ Y, a ∈ k → ∀ v ∈ ZFSet.omega, ZFSet.pair a v ∈ η → v ∈ k := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hηm := hη.mem
  have hHm := hH.mem
  have hXN := hH.trans_mem hX
  have hXo := (hH.inf X hX).1
  let R (n m : ZFSet.{u}) := ∀ i ∈ n, ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair i v ∈ η → v ∈ m
  let Z (n : ZFSet.{u}) := ZFSet.sep (R n) X
  have hZ (n : ℕ) : Z (zfNat n) ∈ H := by
    have hbd : ∃ M : ℕ, ∀ i < n, h i ≤ M :=
      ⟨(Finset.range n).sup h, fun i hi ↦ Finset.le_sup (Finset.mem_range.mpr hi)⟩
    obtain ⟨M, hM⟩ := hbd
    refine hH.up _ (hH.beyond_mem hX (zfNat_mem_omega M)) _ ?_ (fun m hm ↦ ?_)
      (ZFSet.sep_subset.trans hXo)
    · have hn : zfNat.{u} n ∈ N := trans hω (zfNat_mem_omega n)
      exact sep_mem_of_definable (by unfold R; zfdef) hXN
    · obtain ⟨hm, hMm⟩ := mem_beyond.mp hm
      refine ZFSet.mem_sep.mpr ⟨hm, fun i hi v _ hv ↦ ?_⟩
      obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hXo hm)
      rw [hη.eq hv]
      exact zfNat_mem_iff.mpr ((hM i (zfNat_mem_iff.mp hi)).trans_lt (zfNat_mem_iff.mp hMm))
  let f := ZFSet.pairSep (fun n Y ↦ ∀ m ∈ ZFSet.omega, m ∈ Y ↔ m ∈ X ∧ R n m) ZFSet.omega H
  have hf : f ∈ N := pairSep_mem (by unfold R; zfdef) hω hHm
  have hfi {n Y} : ZFSet.pair n Y ∈ f ↔ n ∈ ZFSet.omega ∧ Y = Z n := by
    refine pairSep_iff.trans ⟨fun ⟨hn, hY, h⟩ ↦ ⟨hn, ?_⟩, ?_⟩
    · have hYo := (hH.inf Y hY).1
      exact ZFSet.ext fun m ↦ ⟨fun hm ↦ ZFSet.mem_sep.mpr ((h m (hYo hm)).mp hm),
        fun hm ↦ (h m (hXo (ZFSet.mem_sep.mp hm).1)).mpr (ZFSet.mem_sep.mp hm)⟩
    · rintro ⟨hn, rfl⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨hn, hZ n, fun m _ ↦ ZFSet.mem_sep⟩
  have hff : ZFSet.IsFunc ZFSet.omega H f := by
    refine ⟨pairSep_sub, fun n hn ↦ ⟨Z n, hfi.mpr ⟨hn, rfl⟩, fun Y hY ↦ (hfi.mp hY).2⟩⟩
  have hfa (n : ℕ) : apply f (zfNat n) = Z (zfNat n) :=
    apply_eq_of_mem (isFunction_of_isFunc hff) (hfi.mpr ⟨zfNat_mem_omega n, rfl⟩)
  obtain ⟨Y, hY, hY0, hd⟩ := hH.diag f hf hff fun n m hm ↦ by
    rw [hfa] at hm ⊢
    obtain ⟨hm, h⟩ := ZFSet.mem_sep.mp hm
    exact ZFSet.mem_sep.mpr ⟨hm, fun i hi ↦ h i (ZFSet.mem_insert_of_mem _ hi)⟩
  refine ⟨Y, hY, fun k hk ↦ ?_, fun a ha k hk hak v hv hav ↦ ?_⟩
  · have := hY0 hk
    rw [show (∅ : ZFSet.{u}) = zfNat 0 from rfl, hfa] at this
    exact (ZFSet.mem_sep.mp this).1
  · obtain ⟨a, rfl⟩ := mem_omega_iff.mp ((hH.inf Y hY).1 ha)
    have := hd a ha k hk hak
    rw [hfa] at this
    exact (ZFSet.mem_sep.mp this).2 _ (ZFSet.mem_insert _ _) v hv hav

include hG

/-- The generic real is increasing, its range is the generic set, and it is sparse for every
function of the ground model. -/
theorem exists_real_sparse {h : ℕ → ℕ} {η : ZFSet.{u}} (hη : Width N.carrier h η) :
    ∃ ρ : ℕ → ℕ, Width (N.extend _ hG).carrier ρ (real N.carrier G) ∧ StrictMono ρ ∧
      (∀ n, Next (towerSet N.carrier G) (zfNat (ρ n)) (zfNat (ρ (n + 1)))) ∧
      ∃ m, ∀ n ≥ m, h (ρ n) < ρ (n + 1) := by
  have hrf := isFunc_real hG
  have hri := isFunction_of_isFunc hrf
  have hrn (n : ℕ) : ∃ a : ℕ, ZFSet.pair (zfNat n) (zfNat a) ∈ real N.carrier G := by
    obtain ⟨a, ha⟩ := mem_omega_iff.mp (apply_mem_codomain hrf (zfNat_mem_omega n))
    exact ⟨a, ha ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ zfNat_mem_omega n)⟩
  choose ρ hρ using hrn
  have hρa (n : ℕ) : apply (real N.carrier G) (zfNat n) = zfNat (ρ n) := apply_eq_of_mem hri (hρ n)
  have hρm : StrictMono ρ := strictMono_nat_of_lt_succ fun n ↦ by
    have := real_strictMono hG (zfNat_mem_omega (n + 1)) (zfNat_mem_iff.mpr n.lt_succ_self)
    rw [hρa, hρa] at this
    exact zfNat_mem_iff.mp this
  refine ⟨ρ, ⟨(mem_omegaFunsIn.mp (real_mem_extend N hH hG)).1, hrf, hρ⟩, hρm, fun n ↦ ?_, ?_⟩
  · refine ⟨mem_ran.mpr ⟨_, hρ _⟩, zfNat_mem_iff.mpr (hρm n.lt_succ_self), fun i hi hni ↦ ?_⟩
    obtain ⟨a, ha⟩ := mem_ran.mp hi
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hrf.1 ha)).1
    obtain rfl := hri.2 _ _ _ ha (hρ a)
    exact zfNat_subset_iff.mpr (hρm.monotone (hρm.lt_iff_lt.mp (zfNat_mem_iff.mp hni)))
  · have hηm := hη.mem
    have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
    obtain ⟨m, hm, Y, -, hY, hall⟩ := real_almost hG (R := fun Y ↦ ∀ a ∈ Y, ∀ k ∈ Y, a ∈ k →
      ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair a v ∈ η → v ∈ k) (by zfdef) fun X hX ↦
        exists_sparse hH hη hX
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    refine ⟨m, fun n hn ↦ ?_⟩
    have h1 := hall _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn)
    have h2 := hall _ (zfNat_mem_omega (n + 1)) (zfNat_subset_iff.mpr (by omega))
    rw [hρa] at h1 h2
    exact zfNat_mem_iff.mp (hY _ h1 _ h2 (zfNat_mem_iff.mpr (hρm n.lt_succ_self)) _
      (zfNat_mem_omega _) (hη.val _))

/-- **Localisation below one bound along a generic set.** If a larger model with the same `ω₁`
localises functions along the generic set, and the continuum hypothesis holds in the generic
extension, then the larger model has localisation below one bound. -/
theorem oneBoundLocalizationIn_of_capturesAlong {L W : Set ZFSet.{u}} [TransitiveModel W]
    (hLN : L ⊆ N.carrier) (hNW : (N.extend _ hG).carrier ⊆ W)
    (hcap : CapturesAlong L (N.extend _ hG).carrier W (towerSet N.carrier G))
    (hCH : CHIn (N.extend _ hG).carrier) (h1 : aleph1In W = aleph1In (N.extend _ hG).carrier) :
    OneBoundLocalizationIn W := by
  let V := (N.extend _ hG).carrier
  have hNV : N.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  obtain ⟨c, γ, hγ, hcap⟩ := hcap
  have hγN : Width N.carrier c γ := ⟨hLN hγ.mem, hγ.func, hγ.val⟩
  obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := N.carrier) (f := fun n ↦ 2 ^ 2 ^ n)
    (Primrec.nat_iff.mp ((Primrec₂.unpaired'.mp Nat.Primrec.pow).comp (.const 2)
      ((Primrec₂.unpaired'.mp Nat.Primrec.pow).comp (.const 2) .id)))
  obtain ⟨ι, hι⟩ := exists_width_of_primrec (V := N.carrier) (Primrec.nat_iff.mp .id)
  obtain ⟨μ, hμ⟩ := hι.mul hγN
  obtain ⟨η, hη⟩ := exists_comp hπ hμ
  obtain ⟨ρ, hρ, hρm, hnext, m, hm⟩ := exists_real_sparse hG hη
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := V) (f := fun n ↦ n + m)
    (Primrec.nat_iff.mp (Primrec.nat_add.comp .id (.const m)))
  obtain ⟨ε, hε⟩ := exists_comp hρ hσ
  obtain ⟨δ, hδ⟩ := exists_comp (V := V) ⟨hNV hγN.mem, hγ.func, hγ.val⟩ hε
  obtain ⟨β, hβ⟩ := exists_comp (V := V) ⟨hNV hη.mem, hη.func, hη.val⟩ hε
  have hεi {i j : ℕ} (h : zfNat.{u} (ρ (i + m)) = zfNat (ρ (j + m))) : i = j := by
    have := hρm.injective (zfNat_injective h)
    omega
  have hεm := hε.mem
  have hβm := hβ.mem
  refine oneBoundLocalizationIn_of_slaloms hNW hCH h1 hδ hβ (fun k ↦ ?_) fun g hg hgf hgb ↦ ?_
  · filter_upwards [eventually_ge_atTop k] with n hn
    exact Nat.pow_le_pow_right two_pos (Nat.pow_le_pow_right two_pos (Nat.mul_le_mul_right _
      (hn.trans ((Nat.le_add_right n m).trans hρm.le_apply))))
  have hgi := isFunction_of_isFunc hgf
  have hεW := hNW hεm
  let Q (k v : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ZFSet.pair n k ∈ ε ∧ ZFSet.pair n v ∈ g
  let f := ZFSet.pairSep (fun k v ↦ Q k v ∨ (v = ∅ ∧ ¬∃ v' ∈ ZFSet.omega, Q k v'))
    ZFSet.omega ZFSet.omega
  have hf : f ∈ W := by
    have he := empty_mem W
    exact pairSep_mem (by unfold Q; zfdef) hωW hωW
  have hQu {k v v'} (h : Q k v) (h' : Q k v') : v' = v := by
    obtain ⟨n, hn, h1, h2⟩ := h
    obtain ⟨n', hn', h1', h2'⟩ := h'
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn'
    obtain rfl := hεi ((hε.eq h1).symm.trans (hε.eq h1'))
    exact hgi.2 _ _ _ h2' h2
  have hff : ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
    refine ⟨pairSep_sub, fun k hk ↦ ?_⟩
    by_cases h : ∃ v ∈ ZFSet.omega, Q k v
    · obtain ⟨v, hv, h⟩ := h
      refine ⟨v, pairSep_iff.mpr ⟨hk, hv, .inl h⟩, fun v' hv' ↦ ?_⟩
      obtain ⟨-, -, h' | ⟨-, h'⟩⟩ := pairSep_iff.mp hv'
      exacts [hQu h h', (h' ⟨v, hv, h⟩).elim]
    · refine ⟨∅, pairSep_iff.mpr ⟨hk, ZFSet.omega_zero, .inr ⟨rfl, h⟩⟩, fun v' hv' ↦ ?_⟩
      obtain ⟨-, hv, h' | ⟨h', -⟩⟩ := pairSep_iff.mp hv'
      exacts [(h ⟨v', hv, h'⟩).elim, h']
  let F := ZFSet.pairSep (fun k v ↦ v = ∅ ∨ ∃ n ∈ ZFSet.omega, ZFSet.pair n k ∈ ε ∧
    ∃ j ∈ ZFSet.omega, ZFSet.pair n j ∈ β ∧ v ⊆ j) ZFSet.omega ZFSet.omega
  have hF : F ∈ V := by
    have he := empty_mem V
    exact pairSep_mem (by zfdef) hωV hωV
  obtain ⟨S, hS, hfS⟩ := hcap F hF pairSep_sub (fun k v hkv ↦ by
    obtain ⟨hk, -, rfl | ⟨n, hn, hnk, j, -, hj, hvj⟩⟩ := pairSep_iff.mp hkv
    · obtain ⟨j, hj⟩ := exists_next (towerSet_inf hG) hk
      exact ⟨j, hj, ZFSet.empty_subset _⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [hε.eq hnk]
      rw [hβ.eq hj] at hvj
      exact ⟨_, hnext _, hvj.trans (zfNat_subset_iff.mpr (hm _ (Nat.le_add_left m n)).le)⟩)
    f hf hff fun z hz ↦ by
    obtain ⟨k, hk, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    refine pairSep_iff.mpr ⟨hk, hv, ?_⟩
    obtain ⟨-, -, ⟨n, hn, h1, h2⟩ | ⟨rfl, -⟩⟩ := pairSep_iff.mp hz
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
      exact .inr ⟨_, hn, h1, _, zfNat_mem_omega _, hβ.val n, zfNat_subset_iff.mpr (hgb n v h2)⟩
    · exact .inl rfl
  have hSV := hS.mem
  refine ⟨ZFSet.pairSep (fun n v ↦ ∃ k ∈ ZFSet.omega, ZFSet.pair n k ∈ ε ∧ ZFSet.pair k v ∈ S)
    ZFSet.omega ZFSet.omega, ⟨pairSep_mem (by zfdef) hωV hωV, pairSep_sub, fun n ↦ ?_⟩,
    fun z hz ↦ ?_⟩
  · refine (Set.encard_le_encard fun v hv ↦ ?_).trans (hS.bound (ρ (n + m)))
    obtain ⟨-, -, k, -, hk, hkv⟩ := pairSep_iff.mp hv
    rwa [hε.eq hk] at hkv
  · obtain ⟨n, hn, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact pairSep_iff.mpr ⟨hn, hv, _, zfNat_mem_omega _, hε.val n, hfS (pairSep_iff.mpr
      ⟨zfNat_mem_omega _, hv, .inl ⟨_, hn, hε.val n, hz⟩⟩)⟩

end Generic

variable {M : CTM.{u}} {E : ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **Localisation below one bound from a tower.** The principle holds after an iteration of length
`ω₂` over a model of the continuum hypothesis which localises functions along the sets of a tower
added by the iteration. -/
theorem oneBoundLocalizationIn_of_tower (hS : UsesTower S E) (hE : Spaced (aleph2In M.carrier) E)
    (hne : ∃ β ∈ aleph2In M.carrier, β ∈ E) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) (hL : CapturesTower S E hG) :
    OneBoundLocalizationIn (M.extend _ hG).carrier := by
  obtain ⟨β, hβ, hβE⟩ := hne
  have hβ' := isLimitOrdinal_aleph2In.2.2 _ hβ
  have hd := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ'
  have hJ := csIter_generic_restrict S hd (ZFSet.mem_insert _ _) (csIter_subset_kappa S hd) hG
  obtain ⟨H, hH, he, hle, -, hc⟩ := exists_coord_succ hS hG hβ hβE hβ (selectiveAt hS hE β hβ hβE)
  have hcap := hL β hβ hβE hd hJ
  have hCH' := ProperIteration.csIter_ch S hCH hAll hβ' hJ
  have ha := (iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG).trans
    (iter_aleph1 hAll.proper hd hJ).symm
  revert hcap hCH' ha
  rw! [he hd hJ, hc]
  intro hcap hCH' ha
  exact oneBoundLocalizationIn_of_capturesAlong hH (subset_genericExtension _ (generic_upTo hG
    hβ).one_mem) hle hcap hCH' ha

end TopologyByExample.Forcing.CreatureTower
