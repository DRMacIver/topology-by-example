/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Name
public import TopologyByExample.Forcing.Combinatorics.Splitting
import TopologyByExample.Forcing.Boolean.Expressions
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# A splitting family using the first uncountably many bits

Arrange the bits in rows of length ω. Given a name for an infinite subset of ω,
choose one row outside an elementary submodel containing the name. A condition cannot
decide a common colour on a tail of the set, since the two filters obtained by flipping
this row would read the same set and opposite colours.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel ForcingPoset

variable {M : CTM.{u}} {B : Book M} {A f K θ ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

private theorem avoid {X : ZFSet.{u}} (hx : IsInfiniteSubOmega X) (e : ZFSet.{u} → ZFSet.{u})
    (he : ∀ i ∈ X, ∀ j ∈ X, e i = e j → i = j)
    {D : Set ZFSet.{u}} (hd : D.Finite) {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ n ∈ X, m ∈ n ∧ e n ∉ D := by
  induction D, hd using Set.Finite.induction_on generalizing m with
  | empty => simpa using hx.2 _ hm
  | @insert a D _ _ ih =>
    obtain ⟨n, hn, hmn, hd⟩ := ih hm
    by_cases ha : e n = a
    · obtain ⟨k, hk, hnk, hd'⟩ := ih (hx.1 hn)
      refine ⟨k, hk, mem_trans_of_mem_omega (hx.1 hk) hmn hnk, fun hh ↦ ?_⟩
      have eq := he _ hn _ hk (ha.trans ((Set.mem_insert_iff.mp hh).resolve_right hd').symm)
      exact ZFSet.mem_irrefl _ (eq ▸ hnk)
    exact ⟨n, hn, hmn, by simp [ha, hd]⟩

/-- The coordinates indexed by `f` can be flipped off a submodel containing the parameters,
up to finitely many exceptions depending on the condition. -/
@[expose] def FlipsOn (B : Book M) (A f : ZFSet.{u}) (xs : List ZFSet.{u}) :=
  ∀ θ K, B.Submodel A θ K → (∀ x ∈ xs, x ∈ K) →
    ∀ p ∈ fsDomain M.carrier (aleph2In M.carrier),
    ∃ L R, IsGeneric (B.poset B.index_top) L ∧ IsGeneric (B.poset B.index_top) R ∧
      p ∈ L ∧ p ∈ R ∧ (∀ q ∈ K, q ∈ L ↔ q ∈ R) ∧
      ∃ D : Set ZFSet.{u}, D.Finite ∧ ∀ ξ ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega,
        let β := apply f (ZFSet.pair ξ n)
        β ∉ K → β ∉ D → ¬ (B.StageBit L β ↔ B.StageBit R β)

/-- It suffices to flip a single row, the first one outside the submodel.
The finite exceptional set may depend on the condition. -/
@[expose] def FlipsAt (B : Book M) (A f : ZFSet.{u}) (xs : List ZFSet.{u}) :=
  ∀ θ K, B.Submodel A θ K → (∀ x ∈ xs, x ∈ K) →
    (∀ n ∈ ZFSet.omega, apply f (ZFSet.pair (K ∩ aleph1In M.carrier) n) ∉ K) →
    ∀ p ∈ fsDomain M.carrier (aleph2In M.carrier),
    ∃ L R, IsGeneric (B.poset B.index_top) L ∧ IsGeneric (B.poset B.index_top) R ∧
      p ∈ L ∧ p ∈ R ∧ (∀ q ∈ K, q ∈ L ↔ q ∈ R) ∧
      ∃ D : Set ZFSet.{u}, D.Finite ∧ ∀ n ∈ ZFSet.omega,
        let β := apply f (ZFSet.pair (K ∩ aleph1In M.carrier) n)
        β ∉ D → ¬ (B.StageBit L β ↔ B.StageBit R β)

variable {xs : List ZFSet.{u}}

private theorem FlipsAt.colours (h : B.FlipsAt A f xs)
    (k : B.Submodel A θ K) (hk : ∀ x ∈ xs, x ∈ K) (hf : f ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) (aleph1In M.carrier) f)
    (eξ : ξ = K ∩ aleph1In M.carrier) (hout : ∀ n ∈ ZFSet.omega, apply f (ZFSet.pair ξ n) ∉ K)
    (hg : IsGeneric (B.poset B.index_top) G) (τ : (B.poset B.index_top).Name)
    (ht : τ.code ∈ K) (hx : IsInfiniteSubOmega (τ.eval hg)) (m b : ZFSet.{u})
    (hm : m ∈ ZFSet.omega) (hb : b ∈ ZFSet.omega) :
    ∃ n ∈ τ.eval hg, m ∈ n ∧ (apply f (ZFSet.pair ξ n) ∈ B.bitName.eval hg ↔ b = ∅) := by
  have hξ : ξ ∈ aleph1In M.carrier := eξ.symm ▸ k.inter_aleph1_isOrdinal.2
  let P := B.poset B.index_top
  let e (n) := apply f (ZFSet.pair ξ n)
  by_contra hno
  have bad : ∃ p ∈ G, ∀ L, ∀ hl : IsGeneric P L, p ∈ L →
      IsInfiniteSubOmega (τ.eval hl) ∧
        ∀ n ∈ τ.eval hl, m ∈ n → ¬ (e n ∈ B.bitName.eval hl ↔ b = ∅) := by
    have h1 := trans aleph1In_mem hξ
    have h2 : m ∈ M.carrier := trans omega_mem hm
    have h3 : b ∈ M.carrier := trans omega_mem hb
    have hcone := (cone% P [x := τ, i := P.checkName h1, s := P.checkName h2, y := B.bitName,
      t := P.checkName h3, a := P.checkName hf] in _V =>
        (x ⊆ ZFSet.omega ∧ ∀ k ∈ ZFSet.omega, ∃ n ∈ x, k ∈ n) ∧
          ∀ n ∈ x, s ∈ n → ¬ (apply a (ZFSet.pair i n) ∈ y ↔ t = ∅)) hg
    simp only [forcing_simps] at hcone
    exact hcone ⟨hx, fun _ hn hmn hh ↦ hno ⟨_, hn, hmn, hh⟩⟩
  obtain ⟨p, hp, hbad⟩ := bad
  have hflip := h θ K k hk
  rw [← eξ] at hflip
  obtain ⟨L, R, hl, hr, hpl, hpr, heq, D, hd, hflip⟩ := hflip hout p (hg.subset hp)
  have hc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨u, huv, -⟩ := (k.stage _ k.last B.index_top).exists_bridge hc hl hr
    fun q hq ↦ (heq _ hq).mp
  obtain ⟨hxl, hbl⟩ := hbad L hl hpl
  have hpair {n} (hn : n ∈ ZFSet.omega) := ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩
  obtain ⟨n, hn, hmn, hnD⟩ := avoid hxl e (fun _ ha _ hb he ↦ (ZFSet.pair_inj.mp
    (hi.apply_inj (hpair (hxl.1 ha)) (hpair (hxl.1 hb)) he)).2) hd hm
  have hn' := hxl.1 hn
  have htl : τ.eval hl ∈ genericSubmodel P K L :=
    (mem_genericSubmodel_iff P hl.one_mem).mpr ⟨_, ht, τ.isName, rfl⟩
  have hnr := (u.mem (u.source.omega_sub hn') htl).mp hn
  change u.map n ∈ u.map (val L τ.code) at hnr
  rw [u.fixed_omega hn', huv _ ht τ.isName] at hnr
  have hbr := (hbad R hr hpr).2 n hnr hmn
  have hbn := hbl n hn hmn
  have hβ := isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
    (apply_mem_codomain hi.1 (hpair hn'))
  refine hflip n hn' hnD ?_
  rw [← B.mem_bitName hl hβ, ← B.mem_bitName hr hβ]
  unfold e at hbn hbr
  tauto

/-- Flipping the first row outside each submodel gives a splitting family. -/
theorem FlipsAt.splitting (h : B.FlipsAt A f xs)
    (ha : A ∈ M.carrier) (hxs : ∀ x ∈ xs, x ∈ M.carrier) (hf : f ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) (aleph1In M.carrier) f)
    (hg : IsGeneric (B.poset B.index_top) G) :
    SplittingNumberEqAleph1In (M.extend _ hg).carrier := by
  let V := (M.extend _ hg).carrier
  let O := aleph1In M.carrier
  have ho : O ∈ M.carrier := aleph1In_mem
  have hsub : M.carrier ⊆ V := subset_ext B.index_top hg
  let R (i : ZFSet.{u}) (S : ZFSet.{u}) :=
    ∀ n ∈ ZFSet.omega, n ∈ S ↔ apply f (ZFSet.pair i n) ∈ B.bitName.eval hg
  have hv : f ∈ V := hsub hf
  have hb : B.bitName.eval hg ∈ V := B.bitName.eval_mem hg
  obtain ⟨F, hF, hFf, hR⟩ := exists_selector_of_definable (hsub ho)
    (powersetIn_mem omega_mem) (P := R) (by unfold R; zfdef) fun i hi ↦ by
      have hiv := hsub (trans ho hi)
      let S := ZFSet.sep (fun n ↦ apply f (ZFSet.pair i n) ∈ B.bitName.eval hg) ZFSet.omega
      have hs : S ∈ V := sep_mem_of_definable (by zfdef) omega_mem
      refine ⟨_, (mem_powersetIn omega_mem).mpr ⟨hs, ZFSet.sep_subset⟩, fun n hn ↦ ?_⟩
      simp only [S, ZFSet.mem_sep, and_iff_right hn]
  have hr := ran_mem hF
  have hs := sep_mem_of_definable definable1_infiniteSubOmega hr
  refine ⟨_, hs, fun _ h ↦ (ZFSet.mem_sep.mp h).2, ?_, fun X hx hX ↦ ?_⟩
  · rw [B.aleph1_stage _ hg]
    exact hasInjectionIn_trans hs hr (hsub ho) (hasInjectionIn_of_subset hs ZFSet.sep_subset)
      (hasInjectionIn_ran_of_func (hsub ho) hF hFf)
  obtain ⟨τ, rfl⟩ := (Name.mem_extension_iff hg).mp ((mem_powersetIn omega_mem).mp hx).1
  have hp := prod_mem ho (omega_mem (M := M.carrier))
  obtain ⟨θ, K, k, hk⟩ := B.exists_submodel ha (τ.code :: f :: ZFSet.prod O ZFSet.omega :: xs)
    (by simpa [τ.mem, hf, hp] using hxs)
  simp only [List.forall_mem_cons] at hk
  obtain ⟨hτ, hfk, hpk, hk⟩ := hk
  let ξ := K ∩ O
  have hξ : ξ ∈ O := k.inter_aleph1_isOrdinal.2
  have hout (n) (hn : n ∈ ZFSet.omega) : apply f (ZFSet.pair ξ n) ∉ K := by
    intro hk
    have hi' := ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩
    obtain ⟨x, hx, h1, h2⟩ := k.find ((PureDelta0.mem 0 1).and (PureDelta0.pair_mem 0 2 3))
      [ZFSet.prod O ZFSet.omega, apply f (ZFSet.pair ξ n), f] (by simp [hpk, hk, hfk])
      (P := fun x ↦ x ∈ ZFSet.prod O ZFSet.omega ∧ ZFSet.pair x (apply f (ZFSet.pair ξ n)) ∈ f)
      (fun _ _ ↦ Iff.rfl) ⟨_, k.down (k.member hpk) hi', hi', pair_apply_mem_of_isFunc hi.1 hi'⟩
    obtain rfl := hi.2 _ h1 _ hi' _ (apply_mem_codomain hi.1 hi') h2
      (pair_apply_mem_of_isFunc hi.1 hi')
    exact ZFSet.mem_irrefl ξ (ZFSet.mem_inter.mpr ⟨(k.unpair hx).1, hξ⟩)
  have col := h.colours k hk hf hi (ξ := ξ) rfl hout hg τ hτ hX
  let S := apply F ξ
  have hm : S ∈ ran F := mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hFf hξ⟩
  have hS : S ⊆ ZFSet.omega := ((mem_powersetIn omega_mem).mp (apply_mem_codomain hFf hξ)).2
  have left : IsInfiniteSubOmega (τ.eval hg ∩ S) := by
    refine ⟨fun _ hx ↦ hX.1 (ZFSet.mem_inter.mp hx).1, fun m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, he⟩ := col m ∅ hm ZFSet.omega_zero
    exact ⟨n, ZFSet.mem_inter.mpr ⟨hn, (hR _ hξ n (hX.1 hn)).mpr (he.mpr rfl)⟩, hmn⟩
  have inf : IsInfiniteSubOmega S := left.mono_almost
    (.of_subset fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) hS
  refine ⟨S, ZFSet.mem_sep.mpr ⟨hm, inf⟩, left, fun _ hx ↦ hX.1 (ZFSet.mem_sdiff.mp hx).1,
    fun m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, he⟩ := col m (zfNat 1) hm (zfNat_mem_omega 1)
  refine ⟨n, ZFSet.mem_sdiff.mpr ⟨hn, fun hs ↦ ?_⟩, hmn⟩
  exact one_ne_zero (zfNat_injective (show zfNat.{u} 1 = zfNat 0 from
    he.mp ((hR _ hξ n (hX.1 hn)).mp hs)))

/-- Indexed bits which can be flipped give a splitting family. -/
theorem FlipsOn.splitting (h : B.FlipsOn A f xs)
    (ha : A ∈ M.carrier) (hxs : ∀ x ∈ xs, x ∈ M.carrier) (hf : f ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) (aleph1In M.carrier) f)
    (hg : IsGeneric (B.poset B.index_top) G) :
    SplittingNumberEqAleph1In (M.extend _ hg).carrier := by
  refine FlipsAt.splitting ?_ ha hxs hf hi hg
  intro θ K k hk hout p hp
  obtain ⟨L, R, hl, hr, hpl, hpr, he, D, hd, hf⟩ := h θ K k hk p hp
  exact ⟨L, R, hl, hr, hpl, hpr, he, D, hd,
    fun n hn ↦ hf _ k.inter_aleph1_isOrdinal.2 n hn (hout _ hn)⟩

/-- The first `ω₁` bits of the iteration yield a splitting family. -/
theorem HasPresentations.splitting (h : B.HasPresentations A)
    (good : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hg : IsGeneric (B.poset B.index_top) G) :
    SplittingNumberEqAleph1In (M.extend _ hg).carrier := by
  obtain ⟨f, hf, hi⟩ := hasInjectionIn_infinite_ord_prod_omega (aleph1In_mem (M := M.carrier))
    isOrdinal_aleph1In omega_subset_aleph1In
  refine FlipsOn.splitting (xs := []) ?_ h.mem (by simp) hf hi hg
  intro θ K k _ p hp
  have h0 : B.Index ∅ := B.index_lt (omega_subset_alephNatIn 2 ZFSet.omega_zero)
  obtain ⟨L, R, hl, hr, hpl, hpr, -, he, D, hd, hflip⟩ := h.flip k good h0 hp
  exact ⟨L, R, hl, hr, hpl, hpr, he, D, hd, fun ξ hξ n hn ↦
    hflip _ (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (apply_mem_codomain hi.1 (ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩))) (ZFSet.empty_subset _)⟩

end TopologyByExample.Forcing.Book
