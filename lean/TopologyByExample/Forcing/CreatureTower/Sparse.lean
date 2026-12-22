/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Avoid
public import TopologyByExample.Forcing.CreatureTower.Step
public import TopologyByExample.Forcing.CreatureQSet.Class

/-!
# Localization along a generic set and sparse agreement

Let `T` be the generic set added by Mathias forcing relative to a selective coideal, with
increasing enumeration `r`. Suppose that in a larger model each function `f` with `f k` at most
the next element of `T` after `k` lies in a slalom of the extension by `T` whose widths belong to
the ground model. Then each function `g` of the larger model satisfies `g n ≠ x (r n)` for almost
all `n`, for all but countably many members `x` of a uniformly separated family of the ground
model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias PartitionForcing ProperPreservation CreatureQSet

/-- The set `j` is the least element of `T` after `k`. -/
@[expose] def Next (T k j : ZFSet.{u}) : Prop := j ∈ T ∧ k ∈ j ∧ ∀ i ∈ T, k ∈ i → j ⊆ i

/-- An infinite set of natural numbers has an element after each number. -/
theorem exists_next {T k : ZFSet.{u}} (hT : IsInfiniteSubOmega T) (hk : k ∈ ZFSet.omega) :
    ∃ j, Next T k j := by
  classical
  have h : ∃ i : ℕ, zfNat i ∈ T ∧ k ∈ zfNat i := by
    obtain ⟨m, hm, hkm⟩ := hT.2 k hk
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hT.1 hm)
    exact ⟨i, hm, hkm⟩
  refine ⟨_, (Nat.find_spec h).1, (Nat.find_spec h).2, fun i hi hki ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hT.1 hi)
  exact zfNat_subset_iff.mpr (Nat.find_min' h ⟨hi, hki⟩)

/-- The functions of `W` bounded, by a relation of `V`, by the next element of `T` lie in slaloms
of `V` of a fixed width from `L`. -/
@[expose] def CapturesAlong (L V W : Set ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  ∃ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width L c γ ∧ ∀ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega ZFSet.omega →
    (∀ k m, ZFSet.pair k m ∈ F → ∃ j, Next T k j ∧ m ⊆ j) →
      ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega ZFSet.omega f → f ⊆ F →
        ∃ S, Slim V ZFSet.omega c S ∧ f ⊆ S

/-- Localization for a class of bounds containing the function which gives the number of numbers
at most the next element of `T`. -/
theorem CapturesAlong.of_localizesIn {L V W : Set ZFSet.{u}} [TransitiveModel L]
    [TransitiveModel V] {T : ZFSet.{u}} {𝒲 : WidthClass L} {𝓑 : (ℕ → ℕ) → Prop}
    (h : LocalizesIn 𝒲 𝓑 V W) (hT : IsInfiniteSubOmega T) {c : ℕ → ℕ} {γ : ZFSet.{u}}
    (hc : Width L c γ) (hg : Grows c) (h1 : ∀ n, 1 ≤ c n) (hw : 𝒲.Wide c)
    (hb : ∀ b : ℕ → ℕ, (∀ n, ∃ j, Next T (zfNat n) (zfNat j) ∧ b n = j + 1) → 𝓑 b) :
    CapturesAlong L V W T := by
  refine ⟨c, γ, hc, fun F hF hFs hFT f hf hff hfF ↦ ?_⟩
  have hn (n : ℕ) : ∃ j : ℕ, Next T (zfNat n) (zfNat j) := by
    obtain ⟨j, hj⟩ := exists_next hT (zfNat_mem_omega n)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hT.1 hj.1)
    exact ⟨j, hj⟩
  choose b hbn using hn
  refine h c γ hc hg h1 hw _ omega_mem F hF hFs
    ⟨fun n ↦ b n + 1, hb _ fun n ↦ ⟨b n, hbn n, rfl⟩, fun n ↦ ?_⟩ f hf hff hfF
  refine (Set.encard_le_encard (t := {x | x ∈ zfNat (b n + 1)}) fun m hm ↦ ?_).trans
    (size_zfNat _).le
  obtain ⟨j, hj, hmj⟩ := hFT _ m hm
  have hmj' := hmj.trans (hj.2.2 _ (hbn n).1 (hbn n).2.1)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hFs hm)).2
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hmj'))

/-- Localization in the sense of the Laver property. -/
theorem CapturesAlong.of_localizes {L V W : Set ZFSet.{u}} [TransitiveModel L]
    [TransitiveModel V] {T : ZFSet.{u}} (h : Localizes L V W) (hT : IsInfiniteSubOmega T) :
    CapturesAlong L V W T := by
  obtain ⟨γ, hγ⟩ : ∃ γ, Width L (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  exact .of_localizesIn (𝒲 := ⟨fun _ ↦ True, fun hc hg h1 _ ↦
      let ⟨r, ρ, h1, h2, h3, h4⟩ := hc.exists_root hg h1
      ⟨r, ρ, h1, h2, h3, trivial, h4⟩⟩) (𝓑 := fun _ ↦ True)
    (h.localizesIn _ _) hT hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega) trivial
      fun _ _ ↦ trivial

private theorem pairSep_sub {p : ZFSet.{u} → ZFSet.{u} → Prop} {a b : ZFSet.{u}} :
    ZFSet.pairSep p a b ⊆ ZFSet.prod a b := fun z hz ↦ by
  obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩

/-- A function on finite sequences which gives the width at the last term. -/
private theorem exists_stemWidth {V : Set ZFSet.{u}} [TransitiveModel V] {c : ℕ → ℕ}
    {γ : ZFSet.{u}} (hγ : Width V c γ) :
    ∃ U ∈ V, ZFSet.IsFunc (finSeqs ZFSet.omega) ZFSet.omega U ∧ ∀ t ∈ finSeqs ZFSet.omega,
      dom t = ∅ ∨ ∃ i k : ℕ, dom t = zfNat (i + 1) ∧ ZFSet.pair (zfNat i) (zfNat k) ∈ t ∧
        apply U t = zfNat (c k) := by
  have hγV := hγ.mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  let U := ZFSet.pairSep (fun t b ↦ (dom t = ∅ ∧ b = ∅) ∨ ∃ i ∈ ZFSet.omega, dom t = insert i i ∧
    ∃ k ∈ ZFSet.omega, ZFSet.pair i k ∈ t ∧ ZFSet.pair k b ∈ γ) (finSeqs ZFSet.omega) ZFSet.omega
  have hU : U ∈ V := by
    have he := empty_mem V
    exact pairSep_mem (by zfdef) hF hω
  have hUi {t b} : ZFSet.pair t b ∈ U ↔ t ∈ finSeqs ZFSet.omega ∧ b ∈ ZFSet.omega ∧
      ((dom t = ∅ ∧ b = ∅) ∨ ∃ i ∈ ZFSet.omega, dom t = insert i i ∧
        ∃ k ∈ ZFSet.omega, ZFSet.pair i k ∈ t ∧ ZFSet.pair k b ∈ γ) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hk, hm, h⟩ ↦ ⟨_, hk, _, hm, rfl, h⟩⟩
    rintro ⟨_, hk, _, hm, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hk, hm, h⟩
  have key {t} (ht : t ∈ finSeqs ZFSet.omega) : dom t = ∅ ∨ ∃ i k : ℕ, dom t = zfNat (i + 1) ∧
      ZFSet.pair (zfNat i) (zfNat k) ∈ t := by
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
    rcases n with _ | n
    · exact .inl hn
    obtain ⟨k, hk⟩ := mem_dom.mp (hn ▸ zfNat_mem_iff.mpr n.lt_succ_self : zfNat n ∈ dom t)
    obtain ⟨m, -, hm⟩ := mem_finSeqs.mp ht
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hm.1 hk)).2
    exact .inr ⟨n, k, hn, hk⟩
  have hval {t : ZFSet.{u}} {i k : ℕ} (ht : t ∈ finSeqs ZFSet.omega) (hd : dom t = zfNat (i + 1))
      (hk : ZFSet.pair (zfNat i) (zfNat k) ∈ t) : ZFSet.pair t (zfNat (c k)) ∈ U :=
    hUi.mpr ⟨ht, zfNat_mem_omega _, .inr ⟨_, zfNat_mem_omega i, hd, _, zfNat_mem_omega k, hk,
      hγ.val k⟩⟩
  have hUf : ZFSet.IsFunc (finSeqs ZFSet.omega) ZFSet.omega U := by
    refine ⟨pairSep_sub, fun t ht ↦ ?_⟩
    rcases key ht with hn | ⟨n, k, hn, hk⟩
    · refine ⟨∅, hUi.mpr ⟨ht, ZFSet.omega_zero, .inl ⟨hn, rfl⟩⟩, fun b hb ↦ ?_⟩
      obtain ⟨-, -, ⟨-, h⟩ | ⟨i, -, hi, -⟩⟩ := hUi.mp hb
      · exact h
      · exact (ZFSet.notMem_empty i (hn.symm.trans hi ▸ ZFSet.mem_insert i i)).elim
    · refine ⟨_, hval ht hn hk, fun b hb ↦ ?_⟩
      obtain ⟨-, -, ⟨h, -⟩ | ⟨i, hi, hi', k', -, hk', hb⟩⟩ := hUi.mp hb
      · exact (ZFSet.notMem_empty (zfNat n) (h ▸ mem_dom.mpr ⟨_, hk⟩)).elim
      · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain rfl : n = i := Nat.succ_injective (zfNat_injective (hn.symm.trans hi'))
        obtain rfl := (finSeqs_isFunction ht).2 _ _ _ hk hk'
        exact hγ.eq hb
  exact ⟨U, hU, hUf, fun t ht ↦ (key ht).imp_right fun ⟨i, k, hd, hk⟩ ↦
    ⟨i, k, hd, hk, apply_eq_of_mem (isFunction_of_isFunc hUf) (hval ht hd hk)⟩⟩

section Sparse

variable (N : CTM.{u}) {L W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel W]
  {H : ZFSet.{u}} {hH : Coideal N.carrier H} {G : Set ZFSet.{u}}
  (hG : IsGeneric (towerPoset hH) G) {𝒳 g : ZFSet.{u}}

omit [TransitiveModel L] in
/-- **Sparse agreement.** If a larger model localizes functions along the generic set, then the
enumeration of the generic set witnesses sparse agreement for the families of the ground model. -/
theorem exists_avoiding (hLN : L ⊆ N.carrier) (hNW : (N.extend _ hG).carrier ⊆ W)
    (hcap : CapturesAlong L (N.extend _ hG).carrier W (towerSet N.carrier G))
    (h𝒳 : 𝒳 ∈ N.carrier) (hsub : 𝒳 ⊆ omegaFunsIn N.carrier)
    (hbd : ∀ x ∈ 𝒳, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ 𝒳, ∀ y ∈ 𝒳, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ 𝒳, ∀ u ∈ 𝒳,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i) (hg : g ∈ omegaFunsIn W) :
    ∃ C ∈ N.carrier, IsCountableIn N.carrier C ∧ ∀ x ∈ 𝒳, x ∉ C →
      ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
        apply x (apply (real N.carrier G) n) ≠ apply g n := by
  have hω : ZFSet.omega.{u} ∈ W := omega_mem
  have hrV := (mem_omegaFunsIn.mp (real_mem_extend N hH hG)).1
  have hrf := isFunc_real hG
  have hrW := hNW hrV
  have hri := isFunction_of_isFunc hrf
  obtain ⟨hgW, hgf⟩ := mem_omegaFunsIn.mp hg
  have hgi := isFunction_of_isFunc hgf
  let r := real N.carrier G
  have hT := towerSet_inf hG
  have hrn (n : ℕ) : ∃ a : ℕ, ZFSet.pair (zfNat n) (zfNat a) ∈ r := by
    obtain ⟨a, ha⟩ := mem_omega_iff.mp (apply_mem_codomain hrf (zfNat_mem_omega n))
    exact ⟨a, ha ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ zfNat_mem_omega n)⟩
  choose ρ hρ using hrn
  have hρa (n : ℕ) : apply r (zfNat n) = zfNat (ρ n) := apply_eq_of_mem hri (hρ n)
  have hρm : StrictMono ρ := strictMono_nat_of_lt_succ fun n ↦ by
    have := real_strictMono hG (zfNat_mem_omega (n + 1)) (zfNat_mem_iff.mpr n.lt_succ_self)
    rw [hρa, hρa] at this
    exact zfNat_mem_iff.mp this
  have hρi {n a : ZFSet.{u}} (h : ZFSet.pair n a ∈ r) : ∃ i : ℕ, n = zfNat i ∧ a = zfNat (ρ i) := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hrf.1 h)).1
    exact ⟨i, rfl, hri.2 _ _ _ h (hρ i)⟩
  have hgn (n : ℕ) : ZFSet.pair (zfNat n) (apply g (zfNat n)) ∈ g :=
    pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega n)
  have hnext (n : ℕ) : Next (towerSet N.carrier G) (zfNat (ρ n)) (zfNat (ρ (n + 1))) := by
    refine ⟨mem_ran.mpr ⟨_, hρ _⟩, zfNat_mem_iff.mpr (hρm n.lt_succ_self), fun i hi hni ↦ ?_⟩
    obtain ⟨a, ha⟩ := mem_ran.mp hi
    obtain ⟨m, -, rfl⟩ := hρi ha
    exact zfNat_subset_iff.mpr (hρm.monotone (hρm.lt_iff_lt.mp (zfNat_mem_iff.mp hni)))
  obtain ⟨c, γ, hγ, hcap⟩ := hcap
  let V := (N.extend _ hG).carrier
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  -- the function of the larger model
  let Q (n k m : ZFSet.{u}) := ZFSet.pair n k ∈ r ∧ ZFSet.pair (insert n n) m ∈ g ∧
    ∃ j ∈ ZFSet.omega, ZFSet.pair (insert n n) j ∈ r ∧ m ⊆ j
  let R (k m : ZFSet.{u}) := (∃ n ∈ ZFSet.omega, Q n k m) ∨
    (m = ∅ ∧ ¬ ∃ n ∈ ZFSet.omega, ∃ m' ∈ ZFSet.omega, Q n k m')
  let f := ZFSet.pairSep R ZFSet.omega ZFSet.omega
  have hfW : f ∈ W := by
    have he := empty_mem W
    exact pairSep_mem (by unfold R Q; zfdef) hω hω
  have hfi {k m} : ZFSet.pair k m ∈ f ↔ k ∈ ZFSet.omega ∧ m ∈ ZFSet.omega ∧ R k m := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hk, hm, h⟩ ↦ ⟨_, hk, _, hm, rfl, h⟩⟩
    rintro ⟨_, hk, _, hm, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hk, hm, h⟩
  have hQu {n n' k m m'} (h : Q n k m) (h' : Q n' k m') : m = m' := by
    obtain ⟨i, rfl, hi⟩ := hρi h.1
    obtain ⟨i', rfl, hi'⟩ := hρi h'.1
    obtain rfl := hρm.injective (zfNat_injective (hi.symm.trans hi'))
    exact hgi.2 _ _ _ h.2.1 h'.2.1
  have hff : ZFSet.IsFunc ZFSet.omega ZFSet.omega f := by
    refine ⟨pairSep_sub, fun k hk ↦ ?_⟩
    by_cases h : ∃ n ∈ ZFSet.omega, ∃ m' ∈ ZFSet.omega, Q n k m'
    · obtain ⟨n, hn, m, hm, h⟩ := h
      refine ⟨m, hfi.mpr ⟨hk, hm, .inl ⟨n, hn, h⟩⟩, fun m' hm' ↦ ?_⟩
      obtain ⟨-, -, ⟨n', -, h'⟩ | ⟨-, h'⟩⟩ := hfi.mp hm'
      · exact hQu h' h
      · exact (h' ⟨n, hn, m, hm, h⟩).elim
    · refine ⟨∅, hfi.mpr ⟨hk, ZFSet.omega_zero, .inr ⟨rfl, h⟩⟩, fun m' hm' ↦ ?_⟩
      obtain ⟨-, hm, ⟨n', hn', h'⟩ | ⟨h', -⟩⟩ := hfi.mp hm'
      · exact (h ⟨n', hn', m', hm, h'⟩).elim
      · exact h'
  -- the bounding relation
  let F := ZFSet.pairSep (fun k m ↦ m = ∅ ∨ ∃ n ∈ ZFSet.omega, ZFSet.pair n k ∈ r ∧
    ∃ j ∈ ZFSet.omega, ZFSet.pair (insert n n) j ∈ r ∧ m ⊆ j) ZFSet.omega ZFSet.omega
  have hF : F ∈ V := by
    have he := empty_mem V
    exact pairSep_mem (by zfdef) hωV hωV
  obtain ⟨S, hS, hfS⟩ := hcap F hF pairSep_sub (fun k m hkm ↦ by
    obtain ⟨_, hk, _, -, he, h⟩ := ZFSet.mem_pairSep.mp hkm
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rcases h with rfl | ⟨n, -, hnk, j, -, hj, hmj⟩
    · obtain ⟨j, hj⟩ := exists_next hT hk
      exact ⟨j, hj, ZFSet.empty_subset _⟩
    · obtain ⟨n, rfl, rfl⟩ := hρi hnk
      exact ⟨_, hnext n, hri.2 _ _ _ hj (hρ (n + 1)) ▸ hmj⟩) f hfW hff fun z hz ↦ by
    obtain ⟨k, hk, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    refine ZFSet.mem_pairSep.mpr ⟨k, hk, m, hm, rfl, ?_⟩
    obtain ⟨-, -, ⟨n, hn, h1, -, h2⟩ | ⟨rfl, -⟩⟩ := hfi.mp hz
    exacts [.inr ⟨n, hn, h1, h2⟩, .inl rfl]
  have hSV := hS.mem
  -- the slalom along the generic real
  have hPV : powersetIn V ZFSet.omega.{u} ∈ V := powersetIn_mem hωV
  let I (n m : ZFSet.{u}) := ∃ i ∈ ZFSet.omega, n = insert i i ∧ ∃ k ∈ ZFSet.omega,
    ZFSet.pair i k ∈ r ∧ ZFSet.pair k m ∈ S ∧ ∃ j ∈ ZFSet.omega, ZFSet.pair n j ∈ r ∧ m ⊆ j
  let sl (n : ZFSet.{u}) := ZFSet.sep (I n) ZFSet.omega
  have hsl {n} (hn : n ∈ ZFSet.omega) : sl n ∈ powersetIn V ZFSet.omega := by
    have hnV := trans hωV hn
    exact (mem_powersetIn hωV).mpr ⟨sep_mem_of_definable (by unfold I; zfdef) hωV,
      ZFSet.sep_subset⟩
  let A := ZFSet.pairSep (fun n a ↦ ∀ m ∈ ZFSet.omega, m ∈ a ↔ I n m) ZFSet.omega
    (powersetIn V ZFSet.omega)
  have hA : A ∈ V := pairSep_mem (by unfold I; zfdef) hωV hPV
  have hAi {n a} : ZFSet.pair n a ∈ A ↔ n ∈ ZFSet.omega ∧ a = sl n := by
    constructor
    · intro h
      obtain ⟨_, hn, _, ha, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hao := ((mem_powersetIn hωV).mp ha).2
      exact ⟨hn, ZFSet.ext fun m ↦ ⟨fun hm ↦ ZFSet.mem_sep.mpr ⟨hao hm, (h m (hao hm)).mp hm⟩,
        fun hm ↦ (h m (ZFSet.mem_sep.mp hm).1).mpr (ZFSet.mem_sep.mp hm).2⟩⟩
    · rintro ⟨hn, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, hsl hn, rfl, fun m hm ↦
        ZFSet.mem_sep.trans (and_iff_right hm)⟩
  have hAf : IsFunction A := by
    refine ⟨fun z hz ↦ ?_, fun n a b h h' ↦ (hAi.mp h).2.trans (hAi.mp h').2.symm⟩
    obtain ⟨n, -, a, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨n, a, rfl⟩
  have hAd : dom A = ZFSet.omega := ZFSet.ext fun n ↦
    ⟨fun h ↦ (hAi.mp (mem_dom.mp h).choose_spec).1, fun h ↦ mem_dom.mpr ⟨_, hAi.mpr ⟨h, rfl⟩⟩⟩
  have hAa {n} (hn : n ∈ ZFSet.omega) : apply A n = sl n := apply_eq_of_mem hAf (hAi.mpr ⟨hn, rfl⟩)
  obtain ⟨U, hU, hUf, hUv⟩ := exists_stemWidth (V := N.carrier) ⟨hLN hγ.mem, hγ.func, hγ.val⟩
  obtain ⟨C, hC, -, hCc, hav⟩ := avoid N hG h𝒳 hsub hbd hsep hA hAf hAd hU hUf fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [hAa hn]
    refine ⟨fun m hm ↦ ?_, fun t ht hd htr ↦ ?_⟩
    · obtain ⟨hm, -, -, -, -, -, -, -, j, -, hj, hmj⟩ := ZFSet.mem_sep.mp hm
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain rfl := hri.2 _ _ _ hj (hρ n)
      change _ ∈ insert (apply r (zfNat n)) (apply r (zfNat n))
      rw [hρa]
      exact (zfNat_mem_iff (n := ρ n + 1)).mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hmj))
    have hslV := trans hPV (hsl hn)
    rcases hUv t ht with h | ⟨i, k, hi, hk, hb⟩
    · have : sl (zfNat n) = ∅ := (ZFSet.eq_empty _).mpr fun m hm ↦ by
        obtain ⟨-, i, -, h', -⟩ := ZFSet.mem_sep.mp hm
        exact ZFSet.notMem_empty i ((hd.symm.trans h).symm.trans h' ▸ ZFSet.mem_insert i i)
      exact this ▸ hasInjectionIn_of_subset (empty_mem V) (ZFSet.empty_subset _)
    · obtain ⟨i', he, he'⟩ := hρi (htr hk)
      obtain rfl := zfNat_injective he
      obtain rfl := zfNat_injective he'
      rw [hb]
      refine (hasInjectionIn_iff_size hslV (trans hωV (zfNat_mem_omega _))
        (size_zfNat _ ▸ ENat.natCast_ne_top _)).mpr ?_
      rw [size_zfNat]
      refine (Set.encard_le_encard fun m hm ↦ ?_).trans (hS.bound (ρ i))
      obtain ⟨-, i', hi', h', k, -, hk, hkm, -⟩ := ZFSet.mem_sep.mp hm
      obtain ⟨i', rfl, rfl⟩ := hρi hk
      obtain rfl : i = i' := Nat.succ_injective (zfNat_injective
        ((hd.symm.trans hi).symm.trans h'))
      exact hkm
  refine ⟨C, hC, hCc, fun x hx hxC ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := hav x hx hxC
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  refine ⟨_, zfNat_mem_omega (m + 1), fun n hn hmn he ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hmn := zfNat_subset_iff.mp hmn
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  refine h _ hn (zfNat_subset_iff.mpr (by omega)) ?_
  have hle := hbd x hx _ (zfNat_mem_omega (ρ (n + 1)))
  change apply x (apply r _) ∈ _
  change apply x (apply r _) = _ at he
  rw [hAa hn, he]
  rw [hρa] at he
  rw [he] at hle
  refine ZFSet.mem_sep.mpr ⟨apply_mem_codomain hgf hn, _, zfNat_mem_omega n, rfl, _,
    zfNat_mem_omega (ρ n), hρ n, hfS (hfi.mpr ⟨zfNat_mem_omega _, apply_mem_codomain hgf hn,
      .inl ⟨_, zfNat_mem_omega n, hρ n, hgn (n + 1), _, zfNat_mem_omega _, hρ (n + 1), hle⟩⟩),
    _, zfNat_mem_omega _, hρ (n + 1), hle⟩

end Sparse

end TopologyByExample.Forcing.CreatureTower
