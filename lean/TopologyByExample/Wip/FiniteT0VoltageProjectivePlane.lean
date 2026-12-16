/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart02
public import TopologyByExample.Wip.FiniteT0FullPi1CertProjectivePlane
public import TopologyByExample.Wip.FiniteT0Voltage

/-!
# A two-sheeted universal cover losing the fixed-point property

The thirteen-point projective plane has a rationally acyclic chain complex, witnessed
by the data below from `tools/finite_t0_homology_certificates.py`. Hence it has the
fixed-point property by Lefschetz. Its fundamental group has order two, so the universal
cover has twenty-six points and a fixed-point-free deck involution.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.VoltagePlane

open EdgePath Pi1Cert.Examples GroupCert.Examples HomologyCert

namespace P13Data

/-- The homotopy on the chains with 0 points. -/
def h0 : List ℕ := [
  8590589953]

/-- The homotopy on the chains with 1 point. -/
def h1 : List ℕ := [
  1989368831258542992328626711645041642333691616826685957030448821843718455791806126358529,
  497323237567712835096700952522277174819867430527600066868764169703558741886245816958977,
  497323237567711068222674170583824060513501945905231849485292729693766001500567665377291,
  44602851588836571572341623596892211917094923]

/-- The homotopy on the chains with 2 points. -/
def h2 : List ℕ := [
  60709560811780695872384083773173700139232612264935716799793415325930856215397138433,
  4973239952764022301455135611295804037135397640362099500708795948499359624087995308179457,
  4973239952764034669438506485063576417996712136874304533132307806907659459219484821291014,
  60709560804713280654146656691268261498525730424431144050541415623278807412004552713,
  3533775013099218136171830358517113632440248474030017583461592606085021698,
  60709676598569391997124018715271792657677714902216010311141241604392179324120203264,
  5470570777724181568375030724903481400126545458164359386441957763133045700115869502996482,
  497330826002293370569979786036909773980585903478095793056273881714902979576074019733513,
  5967894014133959376268129134448948618436547016176505932336088410452859317439871712821259,
  497361180435304441284829534721315523780926612807104780806245964386834017397873989189636,
  2486707244769050148019336287507438937363034340242199219271525340013322237282884772364289,
  994669239165424258494820059579676879962878637516549065587574413007092663227797928542209,
  60709676598569391995889896574382624974176987286666729460018221796658374333725933578,
  2984030481178838557048743260712017006505689143079276749497112902137542800688644392419330,
  497353592000734506893936491823191962940005471842476897881591348721172069125732662640642,
  4973239952648240813354123865751119103174693460046943980376551668016668823435737836552193,
  497338414436863304933910825443680342249960598991781161872583705122096537312324734812168,
  1989368831605921026860678484197424338745800290151020352717721060909676235331991704436748,
  822752279331087358248259682864771282402454921826630639426863104]

/-- The homotopy on the chains with 3 points. -/
def h3 : List ℕ := [
  0,
  0]

/-- The homotopy data by level. -/
def hData : ℕ → List ℕ
  | 0 => h0
  | 1 => h1
  | 2 => h2
  | 3 => h3
  | _ => []

/-- The blocks of the reduced complex. -/
def blockData : List ℕ := [
  2486684479233761467182817747013034939788712533666810444411387837525232644660546087485441,
  1492060771949478630771312029224156331704919509785504951775313388585538389001038016413697,
  994692005279659250930117274420930947242714668393714693084970464015578534198012736700417,
  4475985013423268292504613827811897864137789363894687162077608847793731658622310472613889,
  5470563189405401956401350279815059177411549589542954353369078412273188286140254441766915,
  994646473282762843478727746119094859510164490545142408749315853854334417947600202235912,
  1492015241921030071587092682846877261231931114572972322922362036763275240003307034640396,
  822771110636293518290551870792582054292580959152495083632984065]

/-- The certificate. -/
def cert : Cert := certOf projectivePlaneCode hData blockData

/-- The chains have fewer than 4 points. -/
def top : ℕ := 4

end P13Data

/-- The certificate contracts the rational chains of the base. -/
theorem rationallyAcyclic : RationallyAcyclicSpace projectivePlaneCode.Space := by
  have h : P13Data.cert.ok projectivePlaneCode P13Data.top = true := by decide +kernel
  exact rationallyAcyclicSpace_of_cert (Cert.sound_of_ok h) (no_free (by decide +kernel))

theorem fixedPointProperty : FixedPointProperty projectivePlaneCode.Space :=
  have := rationallyAcyclic
  FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace _

/-- The tree used to compute the fundamental group of the base. -/
noncomputable abbrev tree := projectivePlaneTree.tree projectivePlaneTree_check

/-- The total space of the universal cover of the thirteen-point plane. -/
abbrev Cover := Voltage (isCocycle_gen tree)

theorem card_group : Nat.card (EdgePathGroup tree) = 2 := by
  rw [← Nat.card_congr (fundamentalGroupMulEquiv tree).toEquiv,
    Nat.card_congr projectivePlanePi1.toEquiv, cyclic2_card.2]

theorem card_base : Nat.card projectivePlaneCode.Space = 13 := by
  rw [Code.natCard_space]
  rfl

theorem card_cover : Nat.card Cover = 26 := by
  rw [Voltage.card, card_base, card_group]

theorem card_fiber (x : projectivePlaneCode.Space) :
    Nat.card {p : Cover // p.proj = x} = 2 :=
  (Nat.card_congr (Voltage.fiberEquiv _ x)).trans card_group

theorem isCoveringMap : IsCoveringMap (Voltage.proj (hL := isCocycle_gen tree)) :=
  Voltage.isCoveringMap _

theorem simplyConnectedSpace : SimplyConnectedSpace Cover :=
  Voltage.simplyConnectedSpace_gen tree

/-- There are exactly two deck transformations. -/
theorem card_deck :
    Nat.card {f : Cover ≃ₜ Cover // ∀ p, (f p).proj = p.proj} = 2 := by
  have := simplyConnectedSpace
  exact (Voltage.card_deck (isCocycle_gen tree)).trans card_group

private theorem nontrivial_group : Nontrivial (EdgePathGroup tree) := by
  have : Finite (EdgePathGroup tree) := Nat.finite_of_card_ne_zero (by rw [card_group]; decide)
  exact Finite.one_lt_card_iff_nontrivial.mp (by rw [card_group]; decide)

/-- The nonidentity translation is a fixed-point-free involution over the base. -/
theorem exists_deck_involution :
    ∃ f : Cover ≃ₜ Cover, Function.Involutive f ∧
      (∀ p, (f p).proj = p.proj) ∧ ∀ p, f p ≠ p := by
  have := nontrivial_group
  obtain ⟨g, hg⟩ := exists_ne (1 : EdgePathGroup tree)
  have hgg : g * g = 1 := by rw [← sq, ← card_group]; exact pow_card_eq_one'
  refine ⟨Voltage.deck _ g, fun p ↦ ?_, fun _ ↦ rfl,
    fun p hp ↦ hg ((Voltage.deck_eq_self_iff _ _ p).mp hp)⟩
  rw [← Voltage.deck_mul]
  exact (Voltage.deck_eq_self_iff _ _ p).mpr hgg

theorem not_homeomorphismFixedPointProperty : ¬ HomeomorphismFixedPointProperty Cover :=
  have := nontrivial_group
  Voltage.not_homeomorphismFixedPointProperty _

theorem not_fixedPointProperty : ¬ FixedPointProperty Cover :=
  have := nontrivial_group
  Voltage.not_fixedPointProperty _

end TopologyByExample.FinitePoset.VoltagePlane
