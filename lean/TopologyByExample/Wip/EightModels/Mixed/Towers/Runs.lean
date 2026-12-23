/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations
public import TopologyByExample.Wip.EightModels.Mixed.Fusion
public import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Sequences along a chain of submodels

For a countable chain `T` of submodels we construct in the ground model a sequence of members of `T`
which is cofinal in `T`, together with a converging sequence of cuts in these submodels. We also
list the tasks, so that each task occurs infinitely often.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {C K L N T W c h v w x y z α η θ ν 𝓗 : ZFSet.{u}}

/-- Every nonempty countable set has a list in which each element occurs infinitely often. -/
theorem exists_often (hW : W ∈ V) (hc : IsCountableIn V W) (hw : w ∈ W) :
    ∃ g ∈ V, (∀ n, nth g n ∈ W) ∧ ∀ x ∈ W, ∀ m : ℕ, ∃ n, m < n ∧ nth g n = x := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨e, he, hes⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hW hω) hω
    (ZFSet.pair_mem_prod.mpr ⟨hw, ZFSet.omega_zero⟩)
    (isCountableIn_prod hW hω hc isCountableIn_omega)
  have hef := isFunction_of_isFunc hes.1
  let g := ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ x ∈ W, z = ZFSet.pair k x ∧
    ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair k (ZFSet.pair x m) ∈ e) (ZFSet.prod ZFSet.omega W)
  have hg : g ∈ V := by
    refine sep_mem_of_definable ?_ (prod_mem hω hW)
    zfdef
  have hgm {k x : ZFSet.{u}} : ZFSet.pair k x ∈ g ↔ k ∈ ZFSet.omega.{u} ∧ x ∈ W ∧
      ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair k (ZFSet.pair x m) ∈ e := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    refine ⟨fun ⟨_, _, _, _, _, he, h⟩ ↦ ?_, fun ⟨h₁, h₂, h⟩ ↦ ⟨⟨h₁, h₂⟩, k, h₁, x, h₂, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    tauto
  have hgf : IsFunction g := by
    refine ⟨fun z hz ↦ ?_, fun k x y hx hy ↦ ?_⟩
    · obtain ⟨-, k, -, x, -, rfl, -⟩ := ZFSet.mem_sep.mp hz
      exact ⟨k, x, rfl⟩
    · obtain ⟨-, -, m, -, h₁⟩ := hgm.mp hx
      obtain ⟨-, -, n, -, h₂⟩ := hgm.mp hy
      exact (ZFSet.pair_inj.mp (hef.2 _ _ _ h₁ h₂)).1
  refine ⟨g, hg, fun n ↦ ?_, fun x hx m ↦ ?_⟩
  · obtain ⟨y, hy, -⟩ := hes.1.2 (zfNat n) (zfNat_mem_omega n)
    obtain ⟨x, hx, k, hk, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hes.1.1 hy)).2
    have h := hgm.mpr ⟨zfNat_mem_omega n, hx, k, hk, hy⟩
    rw [nth, apply_eq_of_mem hgf h]
    exact hx
  · have hi : Set.Infinite {n : ℕ | nth g n = x} := by
      have h (m : ℕ) : ∃ n : ℕ, ZFSet.pair (zfNat n) (ZFSet.pair x (zfNat m)) ∈ e := by
        obtain ⟨k, hk⟩ := hes.2 _ (ZFSet.pair_mem_prod.mpr ⟨hx, zfNat_mem_omega m⟩)
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk.1
        exact ⟨n, hk.2⟩
      choose f hf using h
      refine Set.infinite_of_injective_forall_mem (f := f) (fun a b hab ↦ ?_) fun m ↦
        apply_eq_of_mem hgf (hgm.mpr ⟨zfNat_mem_omega _, hx, _, zfNat_mem_omega m, hf m⟩)
      have h₁ := hf a
      rw [hab] at h₁
      exact zfNat_injective (ZFSet.pair_inj.mp (hef.2 _ _ _ h₁ (hf b))).2
    by_contra hno
    push Not at hno
    exact hi ((Finset.finite_toSet (Finset.range (m + 1))).subset fun n hn ↦ by
      have := mt (hno n) (not_not_intro hn)
      simpa using by omega)

/-- The traces of densely many conditions, on all members of a chain, are given by countably many
sets. -/
theorem exists_traces (hQ : Thin V Q) (hT : IsChain V θ T) : ∃ 𝓗 ∈ V, IsCountableIn V 𝓗 ∧
    ∀ u ∈ Q.P, ∃ v ∈ Q.P, Q.Le v u ∧ ∃ h ∈ 𝓗, ∀ N ∈ T, Tr Q v h N := by
  obtain ⟨θ', K, hK, hKl⟩ := TreePoset.exists_model_list [T, Q.P, Q.le] (by
    simpa using ⟨hT.mem, Q.P_mem, Q.le_mem⟩)
  have hTK := hKl T (by simp)
  have hPK := hKl Q.P (by simp)
  have hLK := hKl Q.le (by simp)
  obtain ⟨𝓗, h𝓗, hc, hfil, hd⟩ := hQ θ' K hK hPK hLK
  refine ⟨𝓗, h𝓗, hc, fun u hu ↦ ?_⟩
  obtain ⟨v, hvu, h, hh, hv⟩ := hd u hu
  refine ⟨v, hvu.mem_left, hvu, h, hh, fun N hN w hw hwN ↦ ?_⟩
  have hNK := hK.countable_subset (hK.countable_subset hTK hT.countable hN)
    (hT.model N hN).elem.2.1
  have hwK := hNK hwN
  refine ⟨⟨fun h ↦ (hv w).mpr ⟨⟨hw, hwK⟩, h⟩, fun h ↦ ((hv w).mp h).2⟩, fun v' hv' h₁ h₂ ↦ ?_⟩
  let D := ZFSet.sep (fun d ↦ ZFSet.pair d w ∈ Q.le ∨ ∀ e ∈ Q.P, ZFSet.pair e d ∈ Q.le →
    ZFSet.pair e w ∉ Q.le) Q.P
  have hD : D ∈ K := hK.sep hPK ((PureDelta0.pair_mem 0 1 2).or (.ball 3
    ((PureDelta0.pair_mem 0 1 3).imp (PureDelta0.pair_mem 0 2 3).not))) [w, Q.le, Q.P]
      (by simp [hwK, hPK, hLK]) fun _ _ ↦ Iff.rfl
  obtain ⟨d, hdD, hdh⟩ := (hfil h hh).meets D hD ZFSet.sep_subset fun q hq ↦ by
    by_cases h : ∃ e ∈ Q.P, ZFSet.pair e q ∈ Q.le ∧ ZFSet.pair e w ∈ Q.le
    · obtain ⟨e, he, h₁, h₂⟩ := h
      exact ⟨e, ZFSet.mem_sep.mpr ⟨he, .inl h₂⟩, h₁⟩
    · push Not at h
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr h⟩, Q.le_refl q hq⟩
  have hvd := ((hv d).mp hdh).2
  exact (hfil h hh).up d hdh w hwK (((ZFSet.mem_sep.mp hdD).2.resolve_right fun h ↦
    h v' hv' (Q.le_trans h₁ hvd) h₂))

/-- One step along the chain, for the pair `w` of a submodel and an ordinal. -/
private def Go (K w x y : ZFSet.{u}) : Prop := ∀ L ν N η, w = ZFSet.pair L ν → x = ZFSet.pair N η →
  ∃ N' η', y = ZFSet.pair N' η' ∧ (N = N' ∨ N ∈ N') ∧ (L = N' ∨ L ∈ N') ∧ η ⊆ η' ∧
    ((∃ x ∈ N', x ∈ K ∧ ν ∈ x) → ν ∈ η')

/-- **Sequences along a chain.** The set `K` is a chain of cuts, and `C` is a countable set each of
whose elements is below a cut in some member of `T`. -/
theorem exists_runs (hT : IsChain V θ T) (hne : ∃ N, N ∈ T) (hK : K ∈ V)
    (hlin : ∀ x ∈ K, ∀ y ∈ K, x ⊆ y ∨ y ⊆ x) (hα : α ∈ K) (hαT : ∀ N ∈ T, α ∈ N) (hC : C ∈ V)
    (hCc : IsCountableIn V C) (hc : c ∈ C) (hcov : ∀ ν ∈ C, ∃ N ∈ T, ∃ x ∈ N, x ∈ K ∧ ν ∈ x) :
    ∃ 𝒩 ∈ V, ∃ H ∈ V, (∀ L ∈ T, nth 𝒩 0 ⊆ L) ∧ nth H 0 = α ∧ (∀ n, nth 𝒩 n ∈ T ∧ nth H n ∈ K ∧
      nth H n ∈ nth 𝒩 n ∧ (nth 𝒩 n = nth 𝒩 (n + 1) ∨ nth 𝒩 n ∈ nth 𝒩 (n + 1)) ∧
        nth H n ⊆ nth H (n + 1)) ∧
      (∀ L ∈ T, ∃ m, ∀ n, m ≤ n → L = nth 𝒩 n ∨ L ∈ nth 𝒩 n) ∧ ∀ ν ∈ C, ∃ n, ν ∈ nth H n := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨N₀, hN₀, hmin⟩ := hT.exists_least hne
  have htr {L N K : ZFSet.{u}} (hN : N ∈ T) (hK : K ∈ T) (h₁ : L = N ∨ L ∈ N)
      (h₂ : N = K ∨ N ∈ K) : L = K ∨ L ∈ K := by
    rcases h₂ with rfl | h₂
    · exact h₁
    · rcases h₁ with rfl | h₁
      · exact .inr h₂
      · exact .inr (hT.subset hN hK h₂ h₁)
  obtain ⟨g, hg, hgm, hgo⟩ := exists_often (prod_mem hT.mem hC)
    (isCountableIn_prod hT.mem hC hT.countable hCc) (ZFSet.pair_mem_prod.mpr ⟨hN₀, hc⟩)
  let A := ZFSet.sep (fun x ↦ ∃ N ∈ T, ∃ η ∈ N, x = ZFSet.pair N η) (ZFSet.prod T K)
  have hTV := hT.mem
  have hA : A ∈ V := by
    refine sep_mem_of_definable ?_ (prod_mem hTV hK)
    zfdef
  have hAm {N η : ZFSet.{u}} : ZFSet.pair N η ∈ A ↔ N ∈ T ∧ η ∈ K ∧ η ∈ N := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    refine ⟨fun ⟨h₁, _, _, _, h, he⟩ ↦ ?_, fun ⟨h₁, h₂, h₃⟩ ↦ ⟨⟨h₁, h₂⟩, N, h₁, η, h₃, rfl⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₁.1, h₁.2, h⟩
  have hR : Definable3 V fun k x y ↦ Go K (apply g k) x y := by
    have h₀ : Definable3 V (Go K) := by
      have h : Definable3 V fun w x y ↦ ∀ L ∈ V, ∀ ν ∈ V, ∀ N ∈ V, ∀ η ∈ V, w = ZFSet.pair L ν →
          x = ZFSet.pair N η → ∃ N' ∈ V, ∃ η' ∈ V, y = ZFSet.pair N' η' ∧ (N = N' ∨ N ∈ N') ∧
            (L = N' ∨ L ∈ N') ∧ η ⊆ η' ∧ ((∃ x ∈ N', x ∈ K ∧ ν ∈ x) → ν ∈ η') := by zfdef
      refine h.of_iff fun ρ hρ ↦ ⟨fun h L ν N η h₁ h₂ ↦ ?_, fun h L _ ν _ N _ η _ h₁ h₂ ↦ ?_⟩
      · have h₃ := of_pair_mem (h₁ ▸ hρ 0)
        have h₄ := of_pair_mem (h₂ ▸ hρ 1)
        obtain ⟨N', -, η', -, h⟩ := h L h₃.1 ν h₃.2 N h₄.1 η h₄.2 h₁ h₂
        exact ⟨N', η', h⟩
      · obtain ⟨N', η', h₃, h⟩ := h L ν N η h₁ h₂
        have h₄ := of_pair_mem (h₃ ▸ hρ 2)
        exact ⟨N', h₄.1, η', h₄.2, h₃, h⟩
    exact h₀.app (EightModels.DefTerm.apply (.const hg) (.var 0)) (.var 1) (.var 2)
  obtain ⟨f, hf, hfA, hf0, hfs⟩ := exists_sequence_of_definable hA
    (hAm.mpr ⟨hN₀, hα, hαT N₀ hN₀⟩) hR fun k hk x hx ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨N, hN, η, hη, rfl⟩ := (ZFSet.mem_sep.mp hx).2
      obtain ⟨L, hL, ν, hν, he⟩ := ZFSet.mem_prod.mp (hgm n)
      have hηK := (hAm.mp hx).2.1
      obtain ⟨N', hN', hNN', hLN'⟩ : ∃ N' ∈ T, (N = N' ∨ N ∈ N') ∧ (L = N' ∨ L ∈ N') := by
        rcases hT.total N hN L hL with h | h | h
        · exact ⟨L, hL, .inr h, .inl rfl⟩
        · exact ⟨L, hL, .inl h, .inl rfl⟩
        · exact ⟨N, hN, .inl rfl, .inr h⟩
      have hηN' : η ∈ N' := hNN'.elim (· ▸ hη) (hT.subset hN hN' · hη)
      obtain ⟨η', hη', hη'N, h₁, h₂⟩ : ∃ η' ∈ K, η' ∈ N' ∧ η ⊆ η' ∧
          ((∃ x ∈ N', x ∈ K ∧ ν ∈ x) → ν ∈ η') := by
        by_cases h : ∃ x ∈ N', x ∈ K ∧ ν ∈ x
        · obtain ⟨x, hx, hxK, hνx⟩ := h
          rcases hlin η hηK x hxK with h | h
          · exact ⟨x, hxK, hx, h, fun _ ↦ hνx⟩
          · exact ⟨η, hηK, hηN', fun _ ↦ id, fun _ ↦ h hνx⟩
        · exact ⟨η, hηK, hηN', fun _ ↦ id, fun h' ↦ (h h').elim⟩
      refine ⟨_, hAm.mpr ⟨hN', hη', hη'N⟩, fun L₁ ν₁ N₁ η₁ h₃ h₄ ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans h₃)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₄
      exact ⟨N', η', rfl, hNN', hLN', h₁, h₂⟩
  have hfm (n : ℕ) : ∃ N η, nth f n = ZFSet.pair N η ∧ N ∈ T ∧ η ∈ K ∧ η ∈ N := by
    have h := apply_mem_codomain hfA (zfNat_mem_omega n)
    obtain ⟨N, -, η, -, he⟩ := (ZFSet.mem_sep.mp h).2
    exact ⟨N, η, he, hAm.mp (he ▸ h)⟩
  choose Ns ηs hfe hNT hηK hηN using hfm
  have hap {k : ZFSet.{u}} : DefTerm V fun ρ ↦ apply f (ρ 0) :=
    EightModels.DefTerm.apply (.const hf) (.var 0)
  -- the two components of the sequence
  have hsplit {B : ZFSet.{u}} (hB : B ∈ V) (r : ℕ → ZFSet.{u}) (hr : ∀ n, r n ∈ B)
      {S : ZFSet.{u} → ZFSet.{u} → Prop} (hS : Definable2 V S)
      (h : ∀ n y, S (zfNat n) y ↔ y = r n) : ∃ G ∈ V, ∀ n, nth G n = r n := by
    let G := ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ y ∈ B, z = ZFSet.pair k y ∧ S k y)
      (ZFSet.prod ZFSet.omega B)
    have hG : G ∈ V := by
      refine sep_mem_of_definable ?_ (prod_mem hω hB)
      zfdef [hS]
    have hm {n : ℕ} {y : ZFSet.{u}} : ZFSet.pair (zfNat n) y ∈ G ↔ y = r n := by
      rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
      constructor
      · rintro ⟨-, _, -, _, -, he, h'⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact (h n _).mp h'
      · rintro rfl
        exact ⟨⟨zfNat_mem_omega n, hr n⟩, _, zfNat_mem_omega n, _, hr n, rfl, (h n _).mpr rfl⟩
    refine ⟨G, hG, fun n ↦ apply_eq_of_mem ⟨fun z hz ↦ ?_, fun k x y hx hy ↦ ?_⟩ (hm.mpr rfl)⟩
    · obtain ⟨-, k, -, y, -, rfl, -⟩ := ZFSet.mem_sep.mp hz
      exact ⟨k, y, rfl⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1).1
      exact (hm.mp hx).trans (hm.mp hy).symm
  obtain ⟨𝒩, h𝒩, h𝒩n⟩ := hsplit hTV Ns hNT (S := fun k y ↦ ∃ η ∈ V, apply f k = ZFSet.pair y η)
    (.ex' (.eq' (EightModels.DefTerm.apply (.const hf) (.var 1)) (.pair (.var 2) (.var 0))))
    fun n y ↦ ⟨fun ⟨η, _, h⟩ ↦ (ZFSet.pair_inj.mp ((hfe n).symm.trans h)).1.symm, fun h ↦
      ⟨ηs n, trans hK (hηK n), h ▸ hfe n⟩⟩
  obtain ⟨H, hH, hHn⟩ := hsplit hK ηs hηK (S := fun k y ↦ ∃ N ∈ V, apply f k = ZFSet.pair N y)
    (.ex' (.eq' (EightModels.DefTerm.apply (.const hf) (.var 1)) (.pair (.var 0) (.var 2))))
    fun n y ↦ ⟨fun ⟨η, _, h⟩ ↦ (ZFSet.pair_inj.mp ((hfe n).symm.trans h)).2.symm, fun h ↦
      ⟨Ns n, trans hTV (hNT n), h ▸ hfe n⟩⟩
  have hstep (n : ℕ) (L ν : ZFSet.{u}) (h : nth g n = ZFSet.pair L ν) :
      (Ns n = Ns (n + 1) ∨ Ns n ∈ Ns (n + 1)) ∧ (L = Ns (n + 1) ∨ L ∈ Ns (n + 1)) ∧
        ηs n ⊆ ηs (n + 1) ∧ ((∃ x ∈ Ns (n + 1), x ∈ K ∧ ν ∈ x) → ν ∈ ηs (n + 1)) := by
    obtain ⟨N', η', h₁, h₂⟩ := hfs (zfNat n) (zfNat_mem_omega n) L ν _ _ h (hfe n)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hfe (n + 1)).symm.trans h₁)
    exact h₂
  have hstep' (n : ℕ) : (Ns n = Ns (n + 1) ∨ Ns n ∈ Ns (n + 1)) ∧ ηs n ⊆ ηs (n + 1) := by
    obtain ⟨L, -, ν, -, he⟩ := ZFSet.mem_prod.mp (hgm n)
    have h := hstep n L ν he
    exact ⟨h.1, h.2.2.1⟩
  have hmono {m n : ℕ} (hmn : m ≤ n) : Ns m = Ns n ∨ Ns m ∈ Ns n := by
    induction n, hmn using Nat.le_induction with
    | base => exact .inl rfl
    | succ n _ ih => exact htr (hNT n) (hNT _) ih (hstep' n).1
  have h0 : Ns 0 = N₀ ∧ ηs 0 = α := ZFSet.pair_inj.mp ((hfe 0).symm.trans hf0)
  refine ⟨𝒩, h𝒩, H, hH, fun L hL ↦ ?_, (hHn 0).trans h0.2, fun n ↦ ?_, fun L hL ↦ ?_,
    fun ν hν ↦ ?_⟩
  · rw [h𝒩n, h0.1]
    rcases hmin L hL with rfl | h
    · exact fun _ ↦ id
    · exact hT.subset hN₀ hL h
  · simp only [h𝒩n, hHn]
    exact ⟨hNT n, hηK n, hηN n, hstep' n⟩
  · obtain ⟨n, -, hn⟩ := hgo _ (ZFSet.pair_mem_prod.mpr ⟨hL, hc⟩) 0
    refine ⟨n + 1, fun m hm ↦ ?_⟩
    rw [h𝒩n]
    exact htr (hNT _) (hNT m) (hstep n _ _ hn).2.1 (hmono hm)
  · obtain ⟨N, hN, x, hx, hxK, hνx⟩ := hcov ν hν
    obtain ⟨n, -, hn⟩ := hgo _ (ZFSet.pair_mem_prod.mpr ⟨hN, hν⟩) 0
    obtain ⟨-, h₁, -, h₂⟩ := hstep n _ _ hn
    exact ⟨n + 1, hHn _ ▸ h₂ ⟨x, h₁.elim (· ▸ hx) (hT.subset hN (hNT _) · hx), hxK, hνx⟩⟩

end TopologyByExample.Forcing.EightModels.Mixed
