/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuessing.GuessTable
public import TopologyByExample.Forcing.FanGuessing.Late
import TopologyByExample.Forcing.Miller.ReflectClosure
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.FanGuessing.SlowWidth
import all TopologyByExample.Forcing.DiamondModels.MillerSplit
import all TopologyByExample.Forcing.FanGuessing.Internal

/-!
# A ground model guess which is correct

Let `V` be a model of CH and `N` an extension with the same `ω₁` and the Laver property over `V`,
such that countably many dense sets of `N` are met by functions of `V`. We show that for each
history of guesses at the ordinals below `δ` and for each task at `δ` there is a correct guess
which belongs to `V`.

The pairs are given by a function of `V` which infinitely often agrees with a list of permitted
pairs. The initial parts of the second set belong to a slalom of `V`. Its width is so small that
the guess is narrow with respect to all functions with an index below a bound of the history.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel PPointLimit PartitionForcing Runs

/-! ### The relation -/

/-- The set `s` is the composition of `A` with the extension of `t` by the pair `(δ, ζ)`. -/
@[expose] def IsComp (T : Set ZFSet.{u}) (A t δ ζ s : ZFSet.{u}) : Prop :=
  ∀ u ∈ T, u ∈ s ↔ ∃ d ∈ T, ∃ ξ ∈ T, ∃ z ∈ T, (ZFSet.pair d ξ ∈ t ∨ d = δ ∧ ξ = ζ) ∧
    ZFSet.pair ξ z ∈ A ∧ u = ZFSet.pair d z

/-- The guess with the index `ζ` is correct at `δ` for the history `t` and the task `q`. The
parameters are the set of natural numbers, `ω₁` and the two parts of a list of guesses. -/
@[expose] def GuessRel : Relation.{u} := fun T δ t q a b ζ ps ↦ ∃ s ∈ T, ∃ v ∈ T,
  IsComp T (ps 2) t δ ζ s ∧ IsComp T (ps 3) t δ ζ v ∧ IsCorrect T (ps 0) (ps 1) s v q q δ a b

section Definability

open PureDelta0

private theorem isComp_def (A t δ ζ s : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    IsComp T (ρ A) (ρ t) (ρ δ) (ρ ζ) (ρ s)) := by
  have h := PureFormula.ex.{u} (.ex (.ex ((((pair_mem 2 1 (t + 4)).or
    ((eq 2 (δ + 4)).and (eq 1 (ζ + 4)))).and ((pair_mem 1 0 (A + 4)).and
      (isPair 2 0 3))).toPureFormula)))
  have h' := ((mem.{u} 0 (s + 1)).toPureFormula.imp h).and (h.imp (mem 0 (s + 1)).toPureFormula)
  exact .all (h'.of_iff fun _ _ _ _ ↦ iff_iff_implies_and_implies.symm)

theorem guessRel_isFirstOrder : IsFirstOrder GuessRel.{u} := fun δ t q a b ζ p ↦
  .ex (.ex ((isComp_def (2 + p + 2) (t + 2) (δ + 2) (ζ + 2) 1).and
    ((isComp_def (3 + p + 2) (t + 2) (δ + 2) (ζ + 2) 0).and
      (isCorrect_def (0 + p + 2) (1 + p + 2) 1 0 (q + 2) (q + 2) (δ + 2) (a + 2) (b + 2)))))

end Definability

section Correct

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]

theorem isComp_iff {A t δ ζ s : ZFSet.{u}} (hA : A ∈ N) (ht : t ∈ N) (hδ : δ ∈ N) (hζ : ζ ∈ N)
    (hs : s ∈ N) : IsComp N A t δ ζ s ↔ s = comp A (insert (ZFSet.pair δ ζ) t) := by
  have ht' : insert (ZFSet.pair δ ζ) t ∈ N := insert_mem (pair_mem hδ hζ) ht
  have hp {d ξ : ZFSet.{u}} : ZFSet.pair d ξ ∈ insert (ZFSet.pair δ ζ) t ↔
      ZFSet.pair d ξ ∈ t ∨ d = δ ∧ ξ = ζ := by
    rw [ZFSet.mem_insert_iff, or_comm, ZFSet.pair_inj]
  have key {u : ZFSet.{u}} : u ∈ comp A (insert (ZFSet.pair δ ζ) t) ↔ ∃ d ∈ N, ∃ ξ ∈ N, ∃ z ∈ N,
      (ZFSet.pair d ξ ∈ t ∨ d = δ ∧ ξ = ζ) ∧ ZFSet.pair ξ z ∈ A ∧ u = ZFSet.pair d z := by
    rw [mem_comp]
    constructor
    · rintro ⟨d, ξ, z, rfl, h1, h2⟩
      exact ⟨d, trans (dom_mem ht') (mem_dom.mpr ⟨_, h1⟩), ξ, trans (ran_mem ht')
        (mem_ran.mpr ⟨_, h1⟩), z, trans (ran_mem hA) (mem_ran.mpr ⟨_, h2⟩), hp.mp h1, h2, rfl⟩
    · exact fun ⟨d, _, ξ, _, z, _, h1, h2, h3⟩ ↦ ⟨d, ξ, z, h3, hp.mpr h1, h2⟩
  constructor
  · intro h
    ext u
    constructor
    · exact fun hu ↦ key.mpr ((h u (trans hs hu)).mp hu)
    · exact fun hu ↦ (h u (trans (comp_mem hA ht') hu)).mpr (key.mp hu)
  · rintro rfl u -
    exact key

omit [TransitiveModel N] in
/-- Whether a guess is correct depends only on a part of the data. -/
theorem IsCorrect.congr {w o S S' T T' e e' B B' δ f f' x x' : ZFSet.{u}}
    (h : IsCorrect N w o S T e B δ f x)
    (hS : ∀ d, d ∈ δ ∨ d = δ → ∀ k p, Tr S d k p ↔ Tr S' d k p)
    (hSp : ∀ k p, Tr S δ k p → ∃ n ∈ w, ∃ r ∈ w, p = ZFSet.pair n r)
    (hT : ∀ n z, Tr T δ n z ↔ Tr T' δ n z)
    (hf : ∀ y, Reads w e' δ f' y → Reads w e δ f y)
    (hx : ∀ y, Reads w e' δ x' y → Reads w e δ x y)
    (hB : ∀ k ∈ w, ∀ n ∈ w, ∀ r ∈ w, ∀ i ∈ w, ∀ z, z ⊆ i →
      (Tr B k (ZFSet.pair n r) (ZFSet.pair i z) ↔ Tr B' k (ZFSet.pair n r) (ZFSet.pair i z))) :
    IsCorrect N w o S' T' e' B' δ f' x' := by
  have hA {k n r y : ZFSet.{u}} (hk : k ∈ w) (hn : n ∈ w) (hr : r ∈ w) :
      AdmitsAt N w B k (ZFSet.pair n r) y ↔ AdmitsAt N w B' k (ZFSet.pair n r) y := by
    refine forall_congr' fun i ↦ forall_congr' fun hi ↦ forall_congr' fun z ↦ forall_congr' fun _ ↦
      forall_congr' fun c ↦ forall_congr' fun _ ↦ forall_congr' fun hz ↦ forall_congr' fun hc ↦ ?_
    subst hc
    exact not_congr (hB k hk n hn r hr i hi z hz.1)
  refine ⟨fun y hy hr hex m hm ↦ ?_, fun y hy hr n hn ↦ ?_, fun d hd hdδ ↦ ?_⟩
  · obtain ⟨k, hk, hmk, p, hp, hS', hadm⟩ := h.event y hy (hf y hr) (fun k hk ↦ by
      obtain ⟨n, hn, r, hr, p, hp, rfl, h⟩ := hex k hk
      exact ⟨n, hn, r, hr, _, hp, rfl, (hA hk hn hr).mpr h⟩) m hm
    refine ⟨k, hk, hmk, p, hp, (hS δ (.inr rfl) k p).mp hS', ?_⟩
    obtain ⟨n, hn, r, hr, rfl⟩ := hSp k p hS'
    exact (hA hk hn hr).mp hadm
  · obtain ⟨z, hz, h1, h2⟩ := h.part_mem y hy (hx y hr) n hn
    exact ⟨z, hz, h1, (hT n z).mp h2⟩
  · obtain ⟨m, hm, h'⟩ := h.narrow d hd hdδ
    refine ⟨m, hm, fun k hk hmk n hn r hr p hp he ht hkn ↦ ?_⟩
    obtain ⟨W, hW, X, hX, Y, hY, h1, h2⟩ :=
      h' k hk hmk n hn r hr p hp he ((hS d hdδ k p).mpr ht) hkn
    exact ⟨W, hW, X, hX, Y, hY, fun z hz ↦ (h1 z hz).trans (hT n z), h2⟩

/-- The set which is read. -/
private noncomputable def reading (q δ a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ ξ ∈ δ, ZFSet.pair i ξ ∈ q ∧ ξ ∈ a) ZFSet.omega

private theorem reading_mem {q δ a : ZFSet.{u}} (hq : q ∈ N) (hδ : δ ∈ N) (ha : a ∈ N) :
    reading q δ a ∈ N := sep_mem_of_definable (by zfdef) omega_mem

private theorem eq_reading {q δ a y : ZFSet.{u}} (h : Reads ZFSet.omega q δ a y) :
    y = reading q δ a := by
  ext i
  rw [reading, ZFSet.mem_sep]
  exact ⟨fun hi ↦ ⟨h.1 hi, (h.2 i (h.1 hi)).mp hi⟩, fun hi ↦ (h.2 i hi.1).mpr hi.2⟩

/-- Some function of `V` infinitely often gives a permitted pair. -/
private theorem exists_values (hVN : V ⊆ N)
    (hground : ∀ D ∈ N, (∀ a ∈ ZFSet.omega, ∀ s ∈ finSeqs ZFSet.omega,
      ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair a t ∈ D ∧ s ⊆ t) →
        ∃ c ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega c ∧
          ∀ a ∈ ZFSet.omega, ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair a s ∈ D ∧ s ⊆ c)
    {q y : ZFSet.{u}} (hq : q ∈ N) (hy : y ∈ N) :
    ∃ s ∈ V, ZFSet.IsFunc ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega) s ∧
      ((∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, ∃ r ∈ ZFSet.omega, ∃ p ∈ N, p = ZFSet.pair n r ∧
        AdmitsAt N ZFSet.omega q k p y) → ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧
          ∃ p ∈ N, ZFSet.pair k p ∈ s ∧ AdmitsAt N ZFSet.omega q k p y) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hww := prod_mem hw hw
  have h0 : ZFSet.pair ∅ ∅ ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero⟩
  by_cases hex : ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, ∃ r ∈ ZFSet.omega, ∃ p ∈ N,
      p = ZFSet.pair n r ∧ AdmitsAt N ZFSet.omega q k p y
  swap
  · obtain ⟨s, hs, hsf, -⟩ := Singular.select_rel hw hww (R := fun _ _ ↦ True) (by zfdef)
      fun _ _ ↦ ⟨_, h0, trivial⟩
    exact ⟨s, hs, hsf, fun h ↦ (hex h).elim⟩
  obtain ⟨π, hπ, hπf, hπs⟩ := hasSurjectionIn_of_hasInjectionIn hww hw h0
    (hasInjectionIn_omega_prod_omega (M := V))
  have hπN := hVN hπ
  have hwN := hVN hw
  have hwwN := hVN hww
  have hSN := hVN (finSeqs_mem_of_mem hw)
  let D := ZFSet.pairSep (fun m s ↦ ∃ k ∈ ZFSet.omega, m ∈ k ∧ ∃ l ∈ ZFSet.omega,
    ∃ p ∈ ZFSet.prod ZFSet.omega ZFSet.omega, ZFSet.pair k l ∈ s ∧ ZFSet.pair l p ∈ π ∧
      AdmitsAt N ZFSet.omega q k p y) ZFSet.omega (finSeqs ZFSet.omega)
  have hD : D ∈ N := pairSep_mem (by unfold AdmitsAt PartAt Tr; zfdef) hwN hSN
  obtain ⟨c, hc, hcf, hcD⟩ := hground D hD fun m hm s hs ↦ by
    obtain ⟨b, hb⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have hk : zfNat.{u} (b + m + 1) ∈ ZFSet.omega := zfNat_mem_omega _
    have hks : zfNat.{u} (b + m + 1) ∉ dom s := fun h' ↦ by
      rw [hb] at h'
      have := zfNat_mem_iff.mp h'
      omega
    obtain ⟨n, hn, r, hr, p, hp, rfl, hadm⟩ := hex _ hk
    have hnr := ZFSet.pair_mem_prod.mpr ⟨hn, hr⟩
    obtain ⟨l, hl, hlp⟩ := hπs _ hnr
    obtain ⟨t, ht, hst, hkt⟩ := DiamondModels.exists_extension hs hk hl hks
    exact ⟨t, ht, ZFSet.mem_pairSep.mpr ⟨_, hm, t, ht, rfl, _, hk, zfNat_mem_iff.mpr (by omega),
      l, hl, _, hnr, hkt, hlp, hadm⟩, hst⟩
  refine ⟨_, compFunc_mem hw hw hww hc hπ, isFunc_compFunc hcf hπf, fun _ m hm ↦ ?_⟩
  obtain ⟨s, -, hsD, hsc⟩ := hcD m hm
  obtain ⟨m', -, s', -, he, k, hk, hmk, l, hl, p, hp, h1, h2, h3⟩ := ZFSet.mem_pairSep.mp hsD
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨k, hk, hmk, p, trans hwwN hp, pair_mem_compFunc.mpr ⟨hk, hp, l, hl, hsc h1, h2⟩, h3⟩

/-- The initial parts of a set belong to a slalom of a given width. -/
private theorem exists_parts (hVN : V ⊆ N) (hloc : ProperPreservation.Localizes V V N)
    {c : ℕ → ℕ} {γ y : ZFSet.{u}} (hc : Width V c γ) (hg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hy : y ∈ N) : ∃ v ∈ V, v ⊆ cells V ∧ (∀ n, (slice v n).encard ≤ c n) ∧
      ∀ n ∈ ZFSet.omega, ∃ z ∈ N, PartAt y n z ∧ ZFSet.pair n z ∈ v := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF := fins_mem (V := V)
  let f := ZFSet.pairSep (fun n z ↦ PartAt y n z) ZFSet.omega (fins V)
  have hf : f ∈ N := pairSep_mem (by unfold PartAt; zfdef) (hVN hw) (hVN hF)
  have hfi {n z : ZFSet.{u}} : ZFSet.pair n z ∈ f ↔ n ∈ ZFSet.omega ∧ PartAt y n z := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, hn, _, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, h⟩
    · exact fun ⟨hn, h⟩ ↦ ⟨n, hn, z, mem_fins hn h.1, rfl, h⟩
  have hfs {z : ZFSet.{u}} (hz : z ∈ f) : ∃ n ∈ ZFSet.omega, ∃ p, z = ZFSet.pair n p ∧
      PartAt y n p := by
    obtain ⟨n, hn, p, -, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨n, hn, p, rfl, h⟩
  have hff : ZFSet.IsFunc ZFSet.omega (fins V) f := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨ZFSet.sep (· ∈ y) n, hfi.mpr ⟨hn, ZFSet.sep_subset,
      fun j hj ↦ by simp [hj]⟩, fun z hz ↦ ?_⟩⟩
    · obtain ⟨n, hn, p, rfl, h⟩ := hfs hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_fins hn h.1⟩
    · obtain ⟨-, h1, h2⟩ := hfi.mp hz
      ext j
      rw [ZFSet.mem_sep]
      exact ⟨fun h ↦ ⟨h1 h, (h2 j (h1 h)).mp h⟩, fun h ↦ (h2 j h.1).mpr h.2⟩
  have hfc : f ⊆ cells V := fun z hz ↦ by
    obtain ⟨n, hn, p, rfl, h⟩ := hfs hz
    exact pair_mem_cells.mpr ⟨hn, h.1⟩
  obtain ⟨S, hS, hfS⟩ := hloc c γ hc hg h1 (fins V) hF (cells V) cells_mem (fun u hu ↦ by
      obtain ⟨n, hn, z, hz, rfl⟩ := mem_cells.mp hu
      exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_fins hn hz⟩) (fun n ↦ by
    refine Set.Finite.of_finite_image (f := fun z : ZFSet.{u} ↦ {x | x ∈ z})
      ((finite_of_mem_omega (zfNat_mem_omega n)).finite_subsets.subset ?_) fun a _ b _ h ↦
        ZFSet.ext fun x ↦ Set.ext_iff.mp h x
    rintro _ ⟨z, hz, rfl⟩
    exact fun x hx ↦ (pair_mem_cells.mp hz).2 hx) f hf hff hfc
  refine ⟨S ∩ cells V, inter_mem hS.mem cells_mem, fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun n ↦
    (Set.encard_le_encard (slice_mono (fun _ h ↦ (ZFSet.mem_inter.mp h).1) n)).trans (hS.bound n),
      fun n hn ↦ ?_⟩
  obtain ⟨z, hz, -⟩ := hff.2 n hn
  exact ⟨z, trans (hVN hF) (ZFSet.pair_mem_prod.mp (hff.1 hz)).2, (hfi.mp hz).2,
    ZFSet.mem_inter.mpr ⟨hfS hz, hfc hz⟩⟩

variable {A B : ZFSet.{u}}

/-- A width which is slow for all guesses with an index in a countable ordinal. -/
private theorem exists_width_below (hT : IsGuessTable V A B) {β : ZFSet.{u}}
    (hβ : β ∈ aleph1In V) (hβ0 : ∃ ξ, ξ ∈ β) : ∃ c γ, Width V c γ ∧ Grows c ∧ (∀ n, 1 ≤ c n) ∧
      ∀ ξ ∈ β, ∃ m, ∀ n, m ≤ n → ∀ k ≤ n, ∀ r ∈ ZFSet.omega,
        Tr A ξ (zfNat k) (ZFSet.pair (zfNat n) r) → 2 ^ 2 ^ c n ≤ k := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hww := prod_mem hw hw
  have hβV := trans aleph1In_mem hβ
  have hA := hT.left_mem
  obtain ⟨ξ₀, hξ₀⟩ := hβ0
  obtain ⟨h, hh, hhf, hhs⟩ := hasSurjectionIn_of_hasInjectionIn hβV hw hξ₀
    (isCountableIn_of_mem_aleph1In hβ)
  let C := ZFSet.pairSep (fun j y ↦ ∃ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, ∃ r ∈ ZFSet.omega,
    ∃ ξ ∈ β, y = ZFSet.pair k n ∧ ZFSet.pair j ξ ∈ h ∧
      ZFSet.pair ξ (ZFSet.pair k (ZFSet.pair n r)) ∈ A) ZFSet.omega
    (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hC : C ∈ V := pairSep_mem (by zfdef) hw hww
  have hCi {j k n : ZFSet.{u}} : Tr C j k n ↔ j ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧
      n ∈ ZFSet.omega ∧ ∃ r ∈ ZFSet.omega, ∃ ξ ∈ β, ZFSet.pair j ξ ∈ h ∧
        Tr A ξ k (ZFSet.pair n r) := by
    rw [Tr, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨j', hj, y, -, he, k', hk, n', hn, r, hr, ξ, hξ, rfl, h1, h2⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨hj, hk, hn, r, hr, ξ, hξ, h1, h2⟩
    · rintro ⟨hj, hk, hn, r, hr, ξ, hξ, h1, h2⟩
      exact ⟨j, hj, _, ZFSet.pair_mem_prod.mpr ⟨hk, hn⟩, rfl, k, hk, n, hn, r, hr, ξ, hξ, rfl, h1,
        h2⟩
  have hβo : β ⊆ aleph1In V := isOrdinal_aleph1In.isTransitive _ hβ
  have hval (j k : ℕ) : ∃ n : ℕ, ∀ n' : ℕ, Tr C (zfNat j) (zfNat k) (zfNat n') ↔ n = n' := by
    obtain ⟨ξ, hξ, hu⟩ := hhf.2 _ (zfNat_mem_omega j)
    have hξβ := (ZFSet.pair_mem_prod.mp (hhf.1 hξ)).2
    obtain ⟨n, hn, r, hr, h1, h2⟩ := hT.value ξ (hβo hξβ) _ (zfNat_mem_omega k)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨n, fun n' ↦ ⟨fun h' ↦ ?_, ?_⟩⟩
    · obtain ⟨-, -, -, r', -, ξ', -, h3, h4⟩ := hCi.mp h'
      obtain rfl := hu ξ' h3
      exact (zfNat_injective (ZFSet.pair_inj.mp (h2 _ h4)).1).symm
    · rintro rfl
      exact hCi.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega k, hn, r, hr, ξ, hξβ, hξ, h1⟩
  choose f hf using hval
  obtain ⟨c, γ, hc, hg, h1, hs⟩ := exists_slow_width hC f hf
  refine ⟨c, γ, hc, hg, h1, fun ξ hξ ↦ ?_⟩
  obtain ⟨j, hj, hjξ⟩ := hhs ξ hξ
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨m, hm⟩ := hs j
  exact ⟨m, fun n hn k hk r hr ht ↦ hm n hn k hk ((hf j k n).mp (hCi.mpr
    ⟨hj, zfNat_mem_omega k, zfNat_mem_omega n, r, hr, ξ, hξ, hjξ, ht⟩))⟩

/-- **A correct guess of the smaller model.** -/
theorem exists_correct (hVN : V ⊆ N) (h1 : aleph1In N = aleph1In V)
    (hloc : ProperPreservation.Localizes V V N)
    (hground : ∀ D ∈ N, (∀ a ∈ ZFSet.omega, ∀ s ∈ finSeqs ZFSet.omega,
      ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair a t ∈ D ∧ s ⊆ t) →
        ∃ c ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega c ∧
          ∀ a ∈ ZFSet.omega, ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair a s ∈ D ∧ s ⊆ c)
    (hT : IsGuessTable V A B) {δ t q a b : ZFSet.{u}} (hδ : δ ∈ aleph1In V) (ht : t ∈ N)
    (htf : ZFSet.IsFunc δ (aleph1In V) t) (hq : q ∈ N) (ha : a ∈ N) (hb : b ∈ N) :
    ∃ ζ ∈ aleph1In V, GuessRel N δ t q a b ζ (envOfList [ZFSet.omega, aleph1In V, A, B]) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hoV : aleph1In V ∈ V := aleph1In_mem
  have hδV := trans hoV hδ
  have hδN := hVN hδV
  have hyb := reading_mem hq hδN hb
  obtain ⟨s, hs, hsf, hsa⟩ := exists_values hVN hground hq (reading_mem hq hδN ha)
  obtain ⟨ζ₀, hζ₀, hA₀, -⟩ := hT.all s hs hsf ∅ (empty_mem V)
    fun z hz ↦ (ZFSet.notMem_empty z hz).elim
  -- A countable ordinal which contains the indices of the history.
  obtain ⟨β, hβ, htβ, h0β⟩ : ∃ β ∈ aleph1In V, ran t ⊆ β ∧ ζ₀ ∈ β := by
    have hcb : MillerReflect.CountablyBounded N (aleph1In N) :=
      MillerReflect.countablyBounded_of_regular aleph1In_mem
      isRegularCardinalIn_aleph1In omega_mem_aleph1In
    have hdc : IsCountableIn N (dom t) := by
      rw [dom_eq_of_isFunc htf]
      exact isCountableIn_of_mem_aleph1In (h1 ▸ hδ)
    have hrc := countable_ran_of_isFunction ht (isFunction_of_isFunc htf) hdc
    have hζN := hVN (trans hoV hζ₀)
    obtain ⟨β, hβ, h⟩ := hcb (insert ζ₀ (ran t)) (insert_mem hζN (ran_mem ht)) (fun z hz ↦ by
      rw [h1]
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hζ₀
      · obtain ⟨d, hd⟩ := mem_ran.mp hz
        exact (ZFSet.pair_mem_prod.mp (htf.1 hd)).2) (isCountableIn_insert hζN (ran_mem ht) hrc)
    exact ⟨β, h1 ▸ hβ, fun z hz ↦ h (ZFSet.mem_insert_of_mem _ hz), h (ZFSet.mem_insert _ _)⟩
  obtain ⟨c, γ, hc, hg, hc1, hslow⟩ := exists_width_below hT hβ ⟨_, h0β⟩
  obtain ⟨v, hv, hvc, hvs, hvp⟩ := exists_parts hVN hloc hc hg hc1 hyb
  obtain ⟨ζ, hζ, hAζ, hBζ⟩ := hT.all s hs hsf v hv hvc
  have hζN := hVN (trans hoV hζ)
  have hAN := hVN hT.left_mem
  have hBN := hVN hT.right_mem
  have ht' : insert (ZFSet.pair δ ζ) t ∈ N := insert_mem (pair_mem hδN hζN) ht
  have hSN := comp_mem hAN ht'
  have hTN := comp_mem hBN ht'
  -- The values at `δ` are those with the index `ζ`.
  have hδt {ξ : ZFSet.{u}} : ZFSet.pair δ ξ ∈ insert (ZFSet.pair δ ζ) t ↔ ξ = ζ := by
    rw [ZFSet.mem_insert_iff, ZFSet.pair_inj, and_iff_right rfl]
    exact or_iff_left fun h ↦ ZFSet.mem_irrefl δ (ZFSet.pair_mem_prod.mp (htf.1 h)).1
  have hSδ (k p : ZFSet.{u}) : Tr (comp A (insert (ZFSet.pair δ ζ) t)) δ k p ↔
      ZFSet.pair k p ∈ s := by
    rw [Tr, pair_mem_comp]
    exact ⟨fun ⟨ξ, h, h'⟩ ↦ (hAζ k p).mp (hδt.mp h ▸ h'), fun h ↦ ⟨ζ, hδt.mpr rfl,
      (hAζ k p).mpr h⟩⟩
  have hTδ (n z : ZFSet.{u}) : Tr (comp B (insert (ZFSet.pair δ ζ) t)) δ n z ↔
      ZFSet.pair n z ∈ v := by
    rw [Tr, pair_mem_comp]
    exact ⟨fun ⟨ξ, h, h'⟩ ↦ (hBζ n z).mp (hδt.mp h ▸ h'), fun h ↦ ⟨ζ, hδt.mpr rfl,
      (hBζ n z).mpr h⟩⟩
  refine ⟨ζ, hζ, _, hSN, _, hTN, (isComp_iff hAN ht hδN hζN hSN).mpr rfl,
    (isComp_iff hBN ht hδN hζN hTN).mpr rfl, fun y _ hr hex m hm ↦ ?_, fun y _ hr n hn ↦ ?_,
      fun d _ hd ↦ ?_⟩
  · obtain rfl := eq_reading hr
    obtain ⟨k, hk, hmk, p, hp, h, h'⟩ := hsa hex m hm
    exact ⟨k, hk, hmk, p, hp, (hSδ k p).mpr h, h'⟩
  · obtain rfl := eq_reading hr
    obtain ⟨z, hz, h, h'⟩ := hvp n hn
    exact ⟨z, hz, h, (hTδ n z).mpr h'⟩
  · obtain ⟨ξ, hξ, hξd⟩ : ∃ ξ ∈ β, ∀ k p, Tr (comp A (insert (ZFSet.pair δ ζ) t)) d k p →
        Tr A ξ k p := by
      rcases hd with hd | rfl
      · obtain ⟨ξ, hξ, hu⟩ := htf.2 d hd
        refine ⟨ξ, htβ (mem_ran.mpr ⟨d, hξ⟩), fun k p h ↦ ?_⟩
        obtain ⟨ξ', h2, h3⟩ := pair_mem_comp.mp h
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
        · exact (ZFSet.mem_irrefl d ((ZFSet.pair_inj.mp h2).1 ▸ hd)).elim
        · exact hu ξ' h2 ▸ h3
      · exact ⟨ζ₀, h0β, fun k p h ↦ (hA₀ k p).mpr ((hSδ k p).mp h)⟩
    obtain ⟨m, hm⟩ := hslow ξ hξ
    refine ⟨zfNat m, zfNat_mem_omega m, fun k hk hmk n hn r hr p _ he hp hkn ↦ ?_⟩
    subst he
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hkn : k ≤ n := by
      rcases hkn with h | h
      · exact (zfNat_mem_iff.mp h).le
      · exact (zfNat_injective h).le
    have hbd := hm n ((zfNat_mem_iff.mp hmk).le.trans hkn) k hkn r hr (hξd _ _ hp)
    have hFN := hVN (fins_mem (V := V))
    have hnN : zfNat.{u} n ∈ N := trans omega_mem hn
    have hvN := hVN hv
    have hW (z : ZFSet.{u}) : z ∈ ZFSet.sep (fun z ↦ ZFSet.pair (zfNat n) z ∈ v) (fins V) ↔
        ZFSet.pair (zfNat n) z ∈ v := by
      rw [ZFSet.mem_sep, and_iff_right_iff_imp]
      exact fun h ↦ mem_fins hn (pair_mem_cells.mp (hvc h)).2
    refine smallAt_of_encard (sep_mem_of_definable (by zfdef) hFN)
      (fun z ↦ (hW z).trans (hTδ _ z).symm) (le_of_eq_of_le ?_ (hvs n)) hbd
    exact congrArg Set.encard (Set.ext fun z ↦ hW z)

end Correct

end TopologyByExample.Forcing.Capturing
