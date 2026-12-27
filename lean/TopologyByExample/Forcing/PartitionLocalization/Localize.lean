/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Localize
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionLocalization.Homogeneous
public import TopologyByExample.Forcing.PartitionLocalization.Model
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Localization for the poset of fat trees

A function in a generic extension by the poset of fat trees, with values in the sections of a
relation of the ground model with few elements, is captured by a small slalom of the ground model.
For this we find a condition in which every node `t` decides the values with index less than the
length of `t`. Then the number of possible values with index `i` is at most the number of nodes of
length `i + 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionLocalization

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit ProperIteration
open CreatureQSet CreatureQSet.Params

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {p q r s X F E a t : ZFSet.{u}} {n₀ : ℕ}

/-- Entries of a table pass to smaller fat trees. -/
private theorem table_down (hMV : M ⊆ V) (hE : Table (fatPoset D hMV) p X E)
    (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F) (hFX : F ⊆ ZFSet.prod ZFSet.omega X)
    (hr : IsFat D V r) (hrs : r ⊆ s) (h : ZFSet.pair s a ∈ E) : ZFSet.pair r a ∈ E := by
  obtain ⟨i, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (hFX (hEF _ _ h))
  exact hE.down _ _ _ _ h ((fatPoset_le hMV).mpr
    ⟨hr, (mem_fats hMV).mp (hE.sub _ _ _ h).1, hrs⟩)

/-- If all extensions of a node to some level decide a value in the same way, then so does the
node. -/
private theorem decides_of_level' (hMV : M ⊆ V) (hE : Table (fatPoset D hMV) p X E)
    (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F) (hFX : F ⊆ ZFSet.prod ZFSet.omega X)
    (hsat : Saturated (fatPoset D hMV) X E) (hq : IsFat D V q)
    {x : ZFSet.{u}} (ht : t ∈ q) {i L : ℕ} (hx : x ∈ X) (hl : lh t ≤ L)
    (h : ∀ v ∈ q, lh v = L → t ⊆ v → ZFSet.pair (subtreeAt q v) (ZFSet.pair (zfNat i) x) ∈ E) :
    ZFSet.pair (subtreeAt q t) (ZFSet.pair (zfNat i) x) ∈ E := by
  refine hsat _ ((mem_fats hMV).mpr (hq.cone ht)) _ (zfNat_mem_omega i) x hx fun r hr ↦ ?_
  obtain ⟨hr, -, hrq⟩ := (fatPoset_le hMV).mp hr
  obtain ⟨v, hvr, -, hvl⟩ := hr.tree.exists_above hr.tree.ne (n := L) (by rw [lh_empty]; omega)
  refine ⟨subtreeAt r v, (fatPoset_le hMV).mpr ⟨hr.cone hvr, hr, fun _ h ↦ subtreeAt_subset h⟩, ?_⟩
  exact table_down hMV hE hEF hFX (hr.cone hvr) (subtreeAt_mono fun _ h ↦ subtreeAt_subset (hrq h))
    (h v (subtreeAt_subset (hrq hvr)) hvl (hq.tree.sub_of_cone ht (hrq hvr) (by omega)))

/-- A pass of the homogenisation, for the values of a function with a saturated table. -/
private theorem exists_pass_table' (hMV : M ⊆ V) (hE : Table (fatPoset D hMV) r X E)
    (hsat : Saturated (fatPoset D hMV) X E) (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F)
    (hFX : F ⊆ ZFSet.prod ZFSet.omega X) {b s : ℕ → ℕ} (hF : ∀ i, (slice F i).encard ≤ b i)
    (hF0 : ∀ i, (slice F i).Nonempty) {σ : ZFSet.{u}} (hσ : Width V s σ) (hs : StrictMono s)
    (hC : ∀ j, s 0 ≤ j → ∏ i ∈ Finset.range j, b i ≤ Num.C j) (hp : IsFat D V p)
    (hn₀ : n₀ ≤ s 0) (hbig : ∀ t ∈ p, s 0 ≤ lh t → Spl D (n₀ + 1) p t) :
    ∃ q, IsFat D V q ∧ q ⊆ p ∧ (∀ t ∈ q, s 0 ≤ lh t → Spl D n₀ q t) ∧
      ∀ n, ∀ t ∈ q, s n ≤ lh t → lh t < s (n + 1) → ∀ i < lh t,
        (∀ v ∈ p, lh v = s (n + 1) →
          ∃ x, ZFSet.pair (subtreeAt p v) (ZFSet.pair (zfNat i) x) ∈ E) →
        ∃ x, ZFSet.pair (subtreeAt q t) (ZFSet.pair (zfNat i) x) ∈ E := by
  have hEV := hE.mem
  have hX := hE.set
  have hpV := hp.mem
  let U := ZFSet.pairSep (fun v a ↦ ZFSet.pair (subtreeAt p v) a ∈ E) p (ZFSet.prod ZFSet.omega X)
  have hU {v a : ZFSet.{u}} : ZFSet.pair v a ∈ U ↔ v ∈ p ∧ ZFSet.pair (subtreeAt p v) a ∈ E := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h1, h2⟩ ↦ ⟨v, h1, a, hFX (hEF _ _ h2), rfl, h2⟩⟩
    rintro ⟨_, h1, _, -, he, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2⟩
  have hUV : U ∈ V := by
    refine pairSep_mem ?_ hpV (prod_mem omega_mem hX)
    zfdef
    exact .subtreeAt (.const hpV) (.var _)
  obtain ⟨q, hq, hqp, hqb, h⟩ := hp.exists_pass hMV hX hUV hσ hs
    (fun v i x h ↦ hEF _ _ (hU.mp h).2) hF hF0
    (fun i x hx ↦ (ZFSet.pair_mem_prod.mp (hFX hx)).2) hC hn₀ hbig
  refine ⟨q, hq, hqp, hqb, fun n t ht h1 h2 i hi hd ↦ ?_⟩
  obtain ⟨x, hx⟩ := h n t ht h1 h2 i hi fun v hv hvl ↦
    (hd v hv hvl).imp fun x hx ↦ hU.mpr ⟨hv, hx⟩
  obtain ⟨v, hvq, htv, hvl⟩ := hq.tree.exists_above ht h2.le
  have hxX := (ZFSet.pair_mem_prod.mp (hFX (hEF _ _ (hU.mp (hx v hvq hvl htv)).2))).2
  exact ⟨x, decides_of_level' hMV hE hEF hFX hsat hq ht hxX h2.le fun v hv hvl htv ↦
    table_down hMV hE hEF hFX (hq.cone hv) (subtreeAt_mono hqp) (hU.mp (hx v hv hvl htv)).2⟩

/-- Below a condition there is one all of whose late nodes decide the values of a function with
index less than their length. -/
private theorem exists_uniform_cond' (hMV : M ⊆ V) (hE : Table (fatPoset D hMV) p X E)
    (hp : IsFat D V p) (hsat : Saturated (fatPoset D hMV) X E)
    (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F) (hFX : F ⊆ ZFSet.prod ZFSet.omega X) {b : ℕ → ℕ}
    (hF : ∀ i, (slice F i).encard ≤ b i)
    (hC : ∀ᶠ j in Filter.atTop, ∏ i ∈ Finset.range j, b i ≤ Num.C j) :
    ∃ q, IsFat D V q ∧ q ⊆ p ∧ ∃ k, ∀ t ∈ q, k ≤ lh t → ∀ i < lh t,
      ∃ x, ZFSet.pair (subtreeAt q t) (ZFSet.pair (zfNat i) x) ∈ E := by
  have hEX (s n x) (h : ZFSet.pair s (ZFSet.pair n x) ∈ E) : x ∈ X := (hE.sub _ _ _ h).2.2
  have hF0 (i : ℕ) : (slice F i).Nonempty := by
    obtain ⟨_, -, x, hx⟩ := hE.dense _ (zfNat_mem_omega i) p (.refl ((mem_fats hMV).mpr hp))
    exact ⟨x, hEF _ _ hx⟩
  obtain ⟨p₁, hp₁, hpp₁, hlev⟩ := exists_levels hMV hE hp 0
  -- The levels.
  obtain ⟨k₁, hk₁⟩ := hp₁.big 2
  obtain ⟨k₂, hk₂⟩ := Filter.eventually_atTop.mp hC
  obtain ⟨s, σ, hσ, hs, hs0, hsd⟩ := exists_breakpoints hp₁.mem hp₁.tree hE.mem hE.set hEX
    (max (max k₁ k₂) 1) fun l ↦ by
      choose L hL using hlev
      refine ⟨max (l + 1) ((Finset.range l).sup L), by omega, fun v hv' hvl i hi ↦ ?_⟩
      have hiL : L i ≤ (Finset.range l).sup L := Finset.le_sup (Finset.mem_range.mpr hi)
      obtain ⟨x, -, hx⟩ := hL i v hv' (by omega)
      exact ⟨x, hx⟩
  have hC' (j : ℕ) (hj : s 0 ≤ j) := hk₂ j (by omega)
  obtain ⟨q₁, hq₁, hq₁p, hq₁b, h₁⟩ := exists_pass_table' (n₀ := 1) hMV hE hsat hEF hFX hF
    hF0 hσ hs hC' hp₁ (by omega) fun t ht hl ↦ hk₁ t ht (by omega)
  obtain ⟨q₂, hq₂, hq₂p, -, h₂⟩ := exists_pass_table' (n₀ := 0) hMV hE hsat hEF hFX hF
    hF0 hσ hs hC' hq₁ (by omega) hq₁b
  refine ⟨q₂, hq₂, fun _ h ↦ hpp₁.sub (hq₁p (hq₂p h)), s 0, fun t ht hl i hi ↦ ?_⟩
  obtain ⟨n, h3, h4⟩ := exists_block hs hl
  refine h₂ n t ht h3 h4 i hi fun v hv' hvl ↦ ?_
  have hlt := hs (Nat.lt_succ_self (n + 1))
  exact h₁ (n + 1) v hv' hvl.ge (hvl ▸ hlt) i (by omega) fun w hw hwl ↦ hsd (n + 1) w hw hwl i
    (by omega)

/-- Below a condition there is one for which the values of a function are captured by a small
slalom. -/
private theorem exists_slim' (hMV : M ⊆ V) (hE : Table (fatPoset D hMV) p X E)
    (hp : IsFat D V p) (hsat : Saturated (fatPoset D hMV) X E)
    (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F) (hFX : F ⊆ ZFSet.prod ZFSet.omega X)
    {b c : ℕ → ℕ} (hF : ∀ i, (slice F i).encard ≤ b i)
    (hC : ∀ᶠ j in Filter.atTop, ∏ i ∈ Finset.range j, b i ≤ Num.C j)
    (hc : ∀ᶠ j in Filter.atTop, D.W j ≤ c j) (hc1 : ∀ n, 1 ≤ c n) :
    ∃ q, (fatPoset D hMV).Le q p ∧ ∃ S, Slim V X c S ∧
      ∀ n ∈ ZFSet.omega, Hit (fatPoset D hMV) E q S n := by
  have hEV := hE.mem
  have hX := hE.set
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨q, hq, hqp, k, hk⟩ := exists_uniform_cond' hMV hE hp hsat hEF hFX hF hC
  have hqV := hq.mem
  obtain ⟨m₀, hm₀⟩ := Filter.eventually_atTop.mp hc
  let m := max k m₀
  obtain ⟨t₀, ht₀, -, htl⟩ := hq.tree.exists_above hq.tree.ne (n := m) (by rw [lh_empty]; omega)
  have ht₀V := trans hqV ht₀
  have hmV := zfNat_mem (M := V) m
  let S := ZFSet.pairSep (fun i x ↦ ∃ t ∈ q, t₀ ⊆ t ∧
    ((i ∈ zfNat m ∧ dom t = zfNat m) ∨ (zfNat m ⊆ i ∧ dom t = insert i i)) ∧
      ZFSet.pair (subtreeAt q t) (ZFSet.pair i x) ∈ E) ZFSet.omega X
  have hSV : S ∈ V := by
    refine pairSep_mem ?_ hω hX
    zfdef
    exact .subtreeAt (.const hqV) (.var _)
  have hS {i : ℕ} {x : ZFSet.{u}} : ZFSet.pair (zfNat i) x ∈ S ↔ ∃ t ∈ q, t₀ ⊆ t ∧
      lh t = max m (i + 1) ∧ ZFSet.pair (subtreeAt q t) (ZFSet.pair (zfNat i) x) ∈ E := by
    have hd {t : ZFSet.{u}} (ht : t ∈ q) : ((zfNat i ∈ zfNat.{u} m ∧ dom t = zfNat m) ∨
        (zfNat.{u} m ⊆ zfNat i ∧ dom t = insert (zfNat i) (zfNat i))) ↔ lh t = max m (i + 1) := by
      rw [dom_eq (hq.tree.seq ht), show insert (zfNat.{u} i) (zfNat i) = zfNat (i + 1) from rfl,
        zfNat_injective.eq_iff, zfNat_injective.eq_iff, zfNat_mem_iff, zfNat_subset_iff]
      omega
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨t, h1, h2, h3, h4⟩ ↦ ⟨_, zfNat_mem_omega i, x,
      (hE.sub _ _ _ h4).2.2, rfl, t, h1, h2, (hd h1).mpr h3, h4⟩⟩
    rintro ⟨_, -, _, -, he, t, h1, h2, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨t, h1, h2, (hd h1).mp h3, h4⟩
  refine ⟨subtreeAt q t₀, (fatPoset_le hMV).mpr ⟨hq.cone ht₀, hp, fun _ h ↦
    hqp (subtreeAt_subset h)⟩, S,
    ⟨hSV, fun z hz ↦ ?_, fun i ↦ ?_⟩, fun n hn s hs ↦ ?_⟩
  · obtain ⟨i, hi, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
  · choose! g hg using fun x (hx : x ∈ slice S i) ↦ hS.mp hx
    have hinj : Set.InjOn g (slice S i) := fun x hx y hy he ↦
      hE.uniq _ _ _ _ (hg x hx).2.2.2 (he ▸ (hg y hy).2.2.2)
    by_cases hi : i < m
    · refine le_trans (Set.encard_le_one_iff.mpr fun x y hx hy ↦ hinj hx hy ?_)
        (by exact_mod_cast hc1 i)
      have h (x) (hx : x ∈ slice S i) : t₀ = g x := eq_of_lh (hq.tree.seq ht₀)
        (hq.tree.seq (hg x hx).1) (hg x hx).2.1 (by rw [(hg x hx).2.2.1]; omega)
      exact (h x hx).symm.trans (h y hy)
    · refine (Set.encard_le_encard_of_injOn (t := {t | t ∈ D.full ∧ lh t = i + 1})
        (fun x hx ↦ ?_) hinj).trans ((D.encard_level_le (i + 1)).trans ?_)
      · exact ⟨hq.tree.sub (hg x hx).1, by rw [(hg x hx).2.2.1]; omega⟩
      · exact_mod_cast (D.prod_le_W i).trans (hm₀ i (by omega))
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨hsf, -, hsq⟩ := (fatPoset_le hMV).mp hs
    obtain ⟨v, hvs, -, hvl⟩ := hsf.tree.exists_above hsf.tree.ne (n := max m (i + 1))
      (by rw [lh_empty]; omega)
    have hvq := subtreeAt_subset (hsq hvs)
    obtain ⟨x, hx⟩ := hk v hvq (by omega) i (by omega)
    refine ⟨subtreeAt s v, (fatPoset_le hMV).mpr ⟨hsf.cone hvs, hsf, fun _ h ↦ subtreeAt_subset h⟩,
      x,
      hE.down _ _ _ _ hx ((fatPoset_le hMV).mpr ⟨hsf.cone hvs, hq.cone hvq,
        subtreeAt_mono fun _ h ↦ subtreeAt_subset (hsq h)⟩),
      hS.mpr ⟨v, hvq, hq.tree.sub_of_cone ht₀ (hsq hvs) (by omega), hvl, hx⟩⟩

end

/-- **Localization.** Functions in an extension by the poset of fat trees with values in the
sections of a relation of the ground model are captured by slaloms of the ground model of all wide
widths, if the products of the numbers of elements of the sections are small. -/
theorem fatPoset_localizes {M N : CTM.{u}} {D : Params M.carrier}
    (hMN : M.carrier ⊆ N.carrier) (𝓑 : (ℕ → ℕ) → Prop)
    (h𝓑 : ∀ b, 𝓑 b → ∀ᶠ i in Filter.atTop, ∏ t ∈ Finset.range i, b t ≤ Num.C i)
    (H : Set ZFSet.{u}) (hH : IsGeneric (fatPoset D hMN) H) :
    LocalizesIn (widths M.carrier) 𝓑 N.carrier (N.extend _ hH).carrier := by
  intro c γ hγ hcg hc1 hcw X hXM F hF hFX ⟨b, hb, hFb⟩ f hf hfun hfF
  have hX := hMN hXM
  have hγN : Width N.carrier c γ := ⟨hMN hγ.mem, hγ.func, hγ.val⟩
  obtain ⟨p, hp, E, hE, hs, hEF, hsat⟩ := exists_saturated_table hH hX hF hf hfun hfF
  have hh := hE.definable_hit
  have hsl := definable_slim hγN hX
  have hcW : ∀ᶠ j in Filter.atTop, D.W j ≤ c j := (D.W_le hcw).mono fun j hj ↦
    (Nat.le_mul_of_pos_left _ (Nat.succ_pos j)).trans hj
  obtain ⟨q, hq, ⟨S, -, hS, hhit⟩, -⟩ := hH.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ S ∈ N.carrier, Slim N.carrier X c S ∧
      ∀ n ∈ ZFSet.omega, Hit (fatPoset D hMN) E q S n)
    (by zfdef [hh, hsl]) (fun v hv hvp ↦ by
      obtain ⟨q, hq, S, hS, h⟩ := exists_slim' hMN (hE.below hvp) ((mem_fats hMN).mp hv) hsat hEF
        hFX hFb (h𝓑 b hb) hcW hc1
      exact ⟨q, hq.mem_left, hq, S, hS.mem, hS, h⟩)
  refine ⟨S, hS, fun z hz ↦ ?_⟩
  obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
  exact hE.captured hS.mem hH hfun hs hq (hhit n hn) hz

end TopologyByExample.Forcing.PartitionLocalization
